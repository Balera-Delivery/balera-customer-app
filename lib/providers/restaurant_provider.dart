import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import '../core/utils/partner_product_rotation_util.dart';
import '../models/checkout_quote.dart';
import '../models/food_item_model.dart';
import '../models/restaurant_model.dart';
import '../services/restaurant_service.dart';
import '../services/storage_service.dart';

class CartItem {
  final FoodItemModel food;
  int quantity;

  CartItem({
    required this.food,
    this.quantity = 1,
  });

  double get totalPrice => food.price * quantity;
}

class RestaurantProvider extends ChangeNotifier {
  final RestaurantService _restaurantService = RestaurantService();

  final List<RestaurantModel> _restaurants = [];
  final List<FoodItemModel> _foods = [];
  RestaurantModel? _selectedRestaurant;
  FoodItemModel? _selectedFoodItem;
  int _selectedQuantity = 1;

  // Cart for multiple food/product items
  final Map<String, CartItem> _cart = {};

  bool _isLoading = false;
  bool _isLoadingMenu = false;
  bool _isLoadingFoods = false;
  String? _errorMessage;
  String _searchQuery = '';

  List<RestaurantModel> get restaurants => _restaurants;
  List<FoodItemModel> get foods => _foods;

  /// New random seed every app launch: customers see a fresh mix of hotels and dishes each time
  /// they open the app, while the order stays the same during that session.
  final int _sessionSeed = Random().nextInt(1 << 31);

  /// Increases whenever the restaurant/food catalog changes (used to cache derived lists).
  int _catalogVersion = 0;
  int get catalogVersion => _catalogVersion;

  List<FoodItemModel>? _rotatedCache;
  int _rotatedCacheVersion = -1;

  void _markCatalogChanged() {
    _catalogVersion++;
  }

  /// Fair Partner Product Rotation feed (random per app launch, fair across hotels).
  /// Calculated once per catalog change instead of on every screen redraw.
  List<FoodItemModel> get rotatedFoods {
    if (_rotatedCache == null || _rotatedCacheVersion != _catalogVersion) {
      _rotatedCache = PartnerProductRotationUtil.rotateProducts(
        foods: _foods,
        restaurants: _restaurants,
        sessionSeed: _sessionSeed,
      );
      _rotatedCacheVersion = _catalogVersion;
    }
    return _rotatedCache!;
  }

  RestaurantModel? get selectedRestaurant => _selectedRestaurant;
  FoodItemModel? get selectedFoodItem => _selectedFoodItem;
  int get selectedQuantity => _selectedQuantity;

  // Multi-item cart getters
  Map<String, CartItem> get cart => _cart;
  List<CartItem> get cartItems => _cart.values.toList();
  int get totalCartCount => _cart.values.fold(0, (sum, item) => sum + item.quantity);
  double get totalCartPrice => _cart.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  bool isFoodInCart(String foodId) => _cart.containsKey(foodId);
  int getFoodQuantityInCart(String foodId) => _cart[foodId]?.quantity ?? 0;

  /// Cart items grouped by their partner restaurant name / id
  Map<String, List<CartItem>> get cartItemsByPartner {
    final Map<String, List<CartItem>> grouped = {};
    for (final item in _cart.values) {
      final pName = (item.food.restaurantName != null && item.food.restaurantName!.isNotEmpty)
          ? item.food.restaurantName!
          : getRestaurantName(item.food.restaurantId);
      grouped.putIfAbsent(pName, () => []).add(item);
    }
    return grouped;
  }

  /// Number of distinct partners currently represented in the cart
  int get distinctPartnerCount => cartItemsByPartner.keys.length;

  /// Find a restaurant by ID or name
  RestaurantModel? findRestaurantByIdOrName(String identifier) {
    for (final r in _restaurants) {
      if (r.id == identifier || r.code == identifier || r.name.toLowerCase() == identifier.toLowerCase()) {
        return r;
      }
    }
    return null;
  }

  /// Cart as request lines (dish ID + quantity) for the checkout quote and order.
  /// Delivery fees are NOT calculated in the app: the backend quote is the only price source
  /// (highest restaurant fee + an extra-stop fee per additional restaurant).
  List<CartLineRequest> get cartLines => _cart.values
      .map((item) => CartLineRequest(foodItemId: item.food.id, quantity: item.quantity))
      .toList();

  bool get isLoading => _isLoading;
  bool get isLoadingMenu => _isLoadingMenu;
  bool get isLoadingFoods => _isLoadingFoods;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  double get currentFoodPrice {
    if (_cart.isNotEmpty) {
      return totalCartPrice;
    }
    if (_selectedFoodItem == null) return 0.0;
    return _selectedFoodItem!.price * _selectedQuantity;
  }

  RestaurantProvider() {
    // Show the real menu saved from the last visit instantly (no fake sample hotels),
    // then refresh it from the server in the background.
    _loadCachedCatalog();
    fetchRestaurants();
    fetchFoods();
  }

  void _loadCachedCatalog() {
    try {
      final raw = StorageService.getCatalog();
      if (raw == null) return;
      final data = jsonDecode(raw) as Map<String, dynamic>;
      _restaurants.addAll((data['restaurants'] as List? ?? [])
          .map((e) => RestaurantModel.fromJson(e as Map<String, dynamic>)));
      _foods.addAll((data['foods'] as List? ?? [])
          .map((e) => FoodItemModel.fromJson(e as Map<String, dynamic>)));
      _populateFoodsFromRestaurants();
      _markCatalogChanged();
    } catch (_) {
      // Corrupt or old cache: ignore it, the server data replaces it shortly.
      _restaurants.clear();
      _foods.clear();
    }
  }

  /// Saves the current real catalog so the next app launch can show it immediately.
  void _saveCatalog() {
    if (_restaurants.isEmpty && _foods.isEmpty) return;
    try {
      StorageService.saveCatalog(jsonEncode({
        'restaurants': _restaurants.map((r) => r.toJson()).toList(),
        'foods': _foods.map((f) => f.toJson()).toList(),
      }));
    } catch (_) {}
  }

  void _populateFallbackFoods() {
    _foods.clear();
    for (final r in _restaurants) {
      for (final f in r.foods) {
        _foods.add(
          f.copyWith(
            restaurantName: r.name,
            restaurantDeliveryTime: r.deliveryTime,
            restaurantRating: r.rating,
          ),
        );
      }
    }
  }

  String getRestaurantName(String restaurantId) {
    for (final r in _restaurants) {
      if (r.id == restaurantId || r.code == restaurantId) {
        return r.name;
      }
    }
    return 'Partner Restaurant';
  }

  String getRestaurantDeliveryTime(String restaurantId) {
    for (final r in _restaurants) {
      if (r.id == restaurantId || r.code == restaurantId) {
        return r.deliveryTime;
      }
    }
    return '20 - 30 min';
  }

  double getRestaurantRating(String restaurantId) {
    for (final r in _restaurants) {
      if (r.id == restaurantId || r.code == restaurantId) {
        return r.rating;
      }
    }
    return 4.7;
  }

  // Fetch all active partner hotels from backend
  Future<void> fetchRestaurants({String? search}) async {
    _isLoading = true;
    _errorMessage = null;
    if (search != null) _searchQuery = search;
    notifyListeners();

    final response = await _restaurantService.getRestaurants(
      search: _searchQuery.isNotEmpty ? _searchQuery : null,
    );

    if (response.success && response.data != null && response.data!.isNotEmpty) {
      _restaurants.clear();
      _restaurants.addAll(response.data!);

      if (_selectedRestaurant != null) {
        final found = _restaurants.where((r) => r.id == _selectedRestaurant!.id);
        if (found.isNotEmpty) {
          _selectedRestaurant = found.first;
        }
      }
      _errorMessage = null;
    } else {
      // Keep whatever real data we already have (saved catalog). Never show fake sample hotels:
      // their IDs don't exist on the server, so customers couldn't order from them.
      _errorMessage = response.message.isNotEmpty ? response.message : 'Failed to load hotels.';
    }

    // Refresh foods so any new partner foods or restaurants are merged immediately
    _populateFoodsFromRestaurants();
    _markCatalogChanged();
    if (_errorMessage == null && _searchQuery.isEmpty) _saveCatalog();

    _isLoading = false;
    notifyListeners();
  }

  void _populateFoodsFromRestaurants() {
    // If backend foods hasn't loaded separate foods yet, or if offline,
    // ensure all partner dishes from all restaurants are populated
    final Map<String, FoodItemModel> foodMap = {};

    // 1. First add any existing foods
    for (final f in _foods) {
      foodMap[f.id] = f;
    }

    // 2. Add all partner foods from all restaurants
    for (final r in _restaurants) {
      for (final f in r.foods) {
        foodMap[f.id] = f.copyWith(
          restaurantName: r.name,
          restaurantDeliveryTime: r.deliveryTime,
          restaurantRating: r.rating,
        );
      }
    }

    _foods.clear();
    _foods.addAll(foodMap.values);
  }

  // Fetch all partner food dishes across restaurants (GET /api/v1/foods)
  Future<void> fetchFoods({String? search, String? category}) async {
    _isLoadingFoods = true;
    notifyListeners();

    final response = await _restaurantService.getFoods(
      search: search,
      category: category,
    );

    if (response.success && response.data != null && response.data!.isNotEmpty) {
      _foods.clear();
      // Ensure each food has restaurant name & delivery time attached
      for (final f in response.data!) {
        final rName = (f.restaurantName != null && f.restaurantName!.isNotEmpty)
            ? f.restaurantName
            : getRestaurantName(f.restaurantId);
        final rTime = (f.restaurantDeliveryTime != null && f.restaurantDeliveryTime!.isNotEmpty)
            ? f.restaurantDeliveryTime
            : getRestaurantDeliveryTime(f.restaurantId);
        final rRating = f.restaurantRating ?? getRestaurantRating(f.restaurantId);

        _foods.add(
          f.copyWith(
            restaurantName: rName,
            restaurantDeliveryTime: rTime,
            restaurantRating: rRating,
          ),
        );
      }
    } else {
      // Offline or empty response: rebuild dishes from the real hotel menus we already have.
      if (_foods.isEmpty) {
        _populateFallbackFoods();
      }
    }

    _markCatalogChanged();
    if (response.success && search == null && category == null) _saveCatalog();

    _isLoadingFoods = false;
    notifyListeners();
  }

  // Select a hotel and load its menu if needed (initially dish is not chosen until customer picks one)
  Future<void> selectRestaurant(RestaurantModel restaurant) async {
    _selectedRestaurant = restaurant;
    _selectedFoodItem = null;
    _selectedQuantity = 1;
    notifyListeners();

    if (restaurant.foods.isEmpty) {
      _isLoadingMenu = true;
      notifyListeners();

      final res = await _restaurantService.getRestaurantDetails(restaurant.id);
      if (res.success && res.data != null) {
        _selectedRestaurant = res.data;
      }

      _isLoadingMenu = false;
      notifyListeners();
    }
  }

  // Select a specific dish / food item
  void selectFoodItem(FoodItemModel foodItem) {
    _selectedFoodItem = foodItem;
    // Also add to cart for multi-product selection
    addToCart(foodItem);
    notifyListeners();
  }

  // Multi-item cart operations
  void addToCart(FoodItemModel foodItem) {
    if (_cart.containsKey(foodItem.id)) {
      _cart[foodItem.id]!.quantity += 1;
    } else {
      _cart[foodItem.id] = CartItem(food: foodItem, quantity: 1);
    }
    _selectedFoodItem = foodItem;
    _selectedQuantity = _cart[foodItem.id]!.quantity;

    // Automatically set the restaurant that owns this dish
    final matchedRestaurant = _restaurants.cast<RestaurantModel?>().firstWhere(
      (r) => r != null &&
          (r.id == foodItem.restaurantId || r.code == foodItem.restaurantId || r.name == foodItem.restaurantName),
      orElse: () => null,
    );

    if (matchedRestaurant != null) {
      _selectedRestaurant = matchedRestaurant;
    } else if (_selectedRestaurant == null && _restaurants.isNotEmpty) {
      _selectedRestaurant = _restaurants.first;
    }
    notifyListeners();
  }

  void removeFromCart(String foodId) {
    if (_cart.containsKey(foodId)) {
      if (_cart[foodId]!.quantity > 1) {
        _cart[foodId]!.quantity -= 1;
      } else {
        _cart.remove(foodId);
      }
      if (_selectedFoodItem?.id == foodId) {
        if (_cart.isNotEmpty) {
          _selectedFoodItem = _cart.values.last.food;
          _selectedQuantity = _cart.values.last.quantity;
        } else {
          _selectedFoodItem = null;
          _selectedQuantity = 1;
        }
      }
      notifyListeners();
    }
  }

  void deleteFromCart(String foodId) {
    if (_cart.containsKey(foodId)) {
      _cart.remove(foodId);
      if (_selectedFoodItem?.id == foodId) {
        if (_cart.isNotEmpty) {
          _selectedFoodItem = _cart.values.last.food;
          _selectedQuantity = _cart.values.last.quantity;
        } else {
          _selectedFoodItem = null;
          _selectedQuantity = 1;
        }
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    _selectedFoodItem = null;
    _selectedQuantity = 1;
    notifyListeners();
  }

  // Clear selections
  void clearSelection() {
    _selectedRestaurant = null;
    _selectedFoodItem = null;
    _selectedQuantity = 1;
    _cart.clear();
    notifyListeners();
  }

  // Update quantity
  void setQuantity(int qty) {
    if (qty > 0) {
      _selectedQuantity = qty;
      if (_selectedFoodItem != null && _cart.containsKey(_selectedFoodItem!.id)) {
        _cart[_selectedFoodItem!.id]!.quantity = qty;
      }
      notifyListeners();
    }
  }

  void incrementQuantity() {
    _selectedQuantity++;
    if (_selectedFoodItem != null) {
      if (_cart.containsKey(_selectedFoodItem!.id)) {
        _cart[_selectedFoodItem!.id]!.quantity = _selectedQuantity;
      } else {
        _cart[_selectedFoodItem!.id] = CartItem(food: _selectedFoodItem!, quantity: _selectedQuantity);
      }
    }
    notifyListeners();
  }

  void decrementQuantity() {
    if (_selectedQuantity > 1) {
      _selectedQuantity--;
      if (_selectedFoodItem != null && _cart.containsKey(_selectedFoodItem!.id)) {
        _cart[_selectedFoodItem!.id]!.quantity = _selectedQuantity;
      }
      notifyListeners();
    }
  }

  // Formatted summary of selected order for the delivery description (single or multi-item)
  String get formattedDeliveryDescription {
    if (_selectedRestaurant == null && _cart.isEmpty) {
      return '';
    }

    if (_cart.isNotEmpty) {
      final grouped = cartItemsByPartner;
      if (grouped.length == 1) {
        final pName = grouped.keys.first;
        final itemsSummary = grouped[pName]!.map((item) {
          final q = item.quantity > 1 ? '${item.quantity}x ' : '';
          return '$q${item.food.name}';
        }).join(', ');
        final totalPriceStr = 'ETB ${totalCartPrice.toStringAsFixed(0)}';
        return '$itemsSummary (Total: $totalPriceStr) - $pName';
      }

      // Multi-partner order summary
      final List<String> partnerSummaries = [];
      grouped.forEach((pName, items) {
        final dishStr = items.map((i) {
          final q = i.quantity > 1 ? '${i.quantity}x ' : '';
          return '$q${i.food.name}';
        }).join(', ');
        partnerSummaries.add('[$pName]: $dishStr');
      });

      final totalPriceStr = 'ETB ${totalCartPrice.toStringAsFixed(0)}';
      return '${partnerSummaries.join(' + ')} (Total: $totalPriceStr)';
    }

    if (_selectedFoodItem == null) {
      return 'Food Delivery from ${_selectedRestaurant?.name ?? "Partner"}';
    }
    final dish = _selectedFoodItem!.name;
    final qty = _selectedQuantity > 1 ? '${_selectedQuantity}x ' : '';
    final price = 'ETB ${(_selectedFoodItem!.price * _selectedQuantity).toStringAsFixed(0)}';
    return '$qty$dish ($price) - ${_selectedRestaurant?.name ?? "Partner"}';
  }
}
