import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../models/checkout_quote.dart';
import '../models/delivery_model.dart';
import '../services/delivery_service.dart';
import '../services/storage_service.dart';

class DeliveryProvider extends ChangeNotifier {
  final DeliveryService _deliveryService = DeliveryService();

  DeliveryService get deliveryService => _deliveryService;
  final List<DeliveryModel> _deliveries = [];
  DeliveryModel? _activeDelivery;
  LiveTrackingData? _liveTrackingData;
  String? _currentOtp;
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;

  // Pending creation draft state (clean with no default pre-fills)
  String? draftPickup;
  String? draftDestination;
  String? draftItemType;
  String? draftItemDescription;
  String? draftReceiverName;
  String? draftReceiverPhone;
  String? draftInstructions;
  double? draftFoodPrice;
  String? draftRestaurantName;
  String? draftRestaurantId;
  String? draftPaymentMethod;
  String? draftReceiptUrl;
  // Real cart lines (dish ID + quantity) for food orders, and the promo code applied at checkout.
  List<CartLineRequest> draftCartLines = const [];
  String? draftPromoCode;

  // Real coordinates only (from GPS or the restaurant record). Null means "unknown":
  // the backend then uses the restaurant location or the typed address instead of
  // sending the rider to a made-up point.
  double? draftPickupLat;
  double? draftPickupLng;
  double? draftDestinationLat;
  double? draftDestinationLng;

  List<DeliveryModel> get deliveries => _deliveries;
  DeliveryModel? get activeDelivery {
    if (_activeDelivery != null && AppConstants.isOngoing(_activeDelivery!.status)) {
      return _activeDelivery;
    }
    return ongoingDeliveries.isNotEmpty ? ongoingDeliveries.first : null;
  }
  LiveTrackingData? get liveTrackingData => _liveTrackingData;
  String? get currentOtp => _currentOtp;
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  DeliveryProvider() {
    fetchDeliveries();
  }

  // Filtered lists matching screen 17 using backend status enums
  List<DeliveryModel> get ongoingDeliveries =>
      _deliveries.where((d) => AppConstants.isOngoing(d.status)).toList();

  List<DeliveryModel> get completedDeliveries =>
      _deliveries.where((d) => AppConstants.isCompleted(d.status)).toList();

  List<DeliveryModel> get cancelledDeliveries =>
      _deliveries.where((d) => AppConstants.isCancelled(d.status)).toList();

  bool _isFetching = false;

  /// True when the customer has a delivery in progress (used to decide whether to auto-refresh).
  bool get hasOngoingDelivery => ongoingDeliveries.isNotEmpty;

  /// The delivery whose rider is at the drop-off waiting for the customer's code.
  /// (Backend status DELIVERED = arrived at destination; it becomes COMPLETED once the code is checked.)
  DeliveryModel? get awaitingHandoverDelivery {
    for (final d in _deliveries) {
      if (d.status.toUpperCase() == AppConstants.statusDelivered) return d;
    }
    return null;
  }

  /// Compact fingerprint of the list, so a background refresh only redraws when something changed.
  String _signature() => _deliveries
      .map((d) => '${d.id}:${d.status}:${d.paymentStatus}:${d.riderId}:${d.updatedAt?.millisecondsSinceEpoch}')
      .join('|');

  /// Loads the customer's deliveries.
  /// [silent]: background refresh. No loading spinner, no error banner, and listeners are only
  /// notified if the data actually changed (prevents the whole home screen redrawing every few seconds).
  Future<void> fetchDeliveries({String? status, String? search, bool silent = false}) async {
    if (silent && _isFetching) return; // don't stack background requests
    _isFetching = true;

    final before = silent ? _signature() : null;
    final activeBefore = _activeDelivery?.id;

    if (!silent) {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
    }

    final response = await _deliveryService.getDeliveries(
      status: status,
      search: search,
    );
    _isFetching = false;

    if (silent) {
      if (response.success && response.data != null) {
        _applyDeliveries(response.data!);
        if (_signature() != before || _activeDelivery?.id != activeBefore) {
          notifyListeners();
        }
      }
      return;
    }

    if (response.success && response.data != null) {
      _applyDeliveries(response.data!);
      _errorMessage = null;
    } else {
      _errorMessage = response.message.isNotEmpty ? response.message : 'Failed to load deliveries.';
    }

    _isLoading = false;
    notifyListeners();
  }

  void _applyDeliveries(List<DeliveryModel> fresh) {
    _deliveries
      ..clear()
      ..addAll(fresh);
    if (_activeDelivery != null) {
      final found = _deliveries.where((d) => d.id == _activeDelivery!.id && AppConstants.isOngoing(d.status));
      if (found.isNotEmpty) {
        _activeDelivery = found.first;
      } else {
        _activeDelivery = ongoingDeliveries.isNotEmpty ? ongoingDeliveries.first : null;
      }
    } else if (ongoingDeliveries.isNotEmpty) {
      _activeDelivery = ongoingDeliveries.first;
    }
  }

  void setDraftDetails({
    String? pickup,
    String? destination,
    String? itemType,
    String? itemDescription,
    String? receiverName,
    String? receiverPhone,
    String? instructions,
    double? foodPrice,
    String? restaurantName,
    String? restaurantId,
    double? pickupLat,
    double? pickupLng,
    double? destinationLat,
    double? destinationLng,
    String? paymentMethod,
    String? receiptUrl,
    bool replaceCoordinates = false,
  }) {
    if (pickup != null) draftPickup = pickup;
    if (destination != null) draftDestination = destination;
    if (itemType != null) draftItemType = itemType;
    if (itemDescription != null) draftItemDescription = itemDescription;
    if (receiverName != null) draftReceiverName = receiverName;
    if (receiverPhone != null) draftReceiverPhone = receiverPhone;
    if (instructions != null) draftInstructions = instructions;
    if (foodPrice != null) draftFoodPrice = foodPrice;
    if (restaurantName != null) draftRestaurantName = restaurantName;
    if (restaurantId != null) draftRestaurantId = restaurantId;
    if (replaceCoordinates) {
      // Replace even with null, so an old GPS point can't be attached to a new address.
      draftPickupLat = pickupLat;
      draftPickupLng = pickupLng;
      draftDestinationLat = destinationLat;
      draftDestinationLng = destinationLng;
    } else {
      if (pickupLat != null) draftPickupLat = pickupLat;
      if (pickupLng != null) draftPickupLng = pickupLng;
      if (destinationLat != null) draftDestinationLat = destinationLat;
      if (destinationLng != null) draftDestinationLng = destinationLng;
    }
    if (paymentMethod != null) draftPaymentMethod = paymentMethod;
    if (receiptUrl != null) draftReceiptUrl = receiptUrl;
    notifyListeners();
  }

  // Clear draft
  void clearDraft() {
    draftPickup = null;
    draftDestination = null;
    draftItemType = null;
    draftItemDescription = null;
    draftReceiverName = null;
    draftReceiverPhone = null;
    draftInstructions = null;
    draftFoodPrice = null;
    draftRestaurantName = null;
    draftRestaurantId = null;
    draftPaymentMethod = null;
    draftReceiptUrl = null;
    draftPickupLat = null;
    draftPickupLng = null;
    draftDestinationLat = null;
    draftDestinationLng = null;
    draftCartLines = const [];
    draftPromoCode = null;
    notifyListeners();
  }

  // Create new delivery request (POST /api/v1/customer/deliveries)
  Future<DeliveryModel> createDeliveryFromDraft() async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    final currentUser = StorageService.getUser();
    final pickup = (draftPickup != null && draftPickup!.trim().isNotEmpty) ? draftPickup!.trim() : 'Pickup Location';
    final destination = (draftDestination != null && draftDestination!.trim().isNotEmpty) ? draftDestination!.trim() : 'Destination';
    final itemDesc = (draftItemDescription != null && draftItemDescription!.trim().isNotEmpty) ? draftItemDescription!.trim() : 'Item';
    final itemT = (draftItemType != null && draftItemType!.trim().isNotEmpty) ? draftItemType!.trim() : 'Package';
    final receiverN = (draftReceiverName != null && draftReceiverName!.trim().isNotEmpty)
        ? draftReceiverName!.trim()
        : (currentUser?.fullName.isNotEmpty == true ? currentUser!.fullName : 'Valued Customer');
    final receiverP = (draftReceiverPhone != null && draftReceiverPhone!.trim().isNotEmpty)
        ? draftReceiverPhone!.trim()
        : (currentUser?.phoneNumber.isNotEmpty == true ? currentUser!.phoneNumber : '');

    // The rider must be able to call the receiver; never send a made-up number.
    if (receiverP.isEmpty) {
      _isSubmitting = false;
      _errorMessage = 'Please add a receiver phone number so the rider can reach you.';
      notifyListeners();
      throw Exception(_errorMessage);
    }

    final response = await _deliveryService.createDelivery(
      pickupLocation: pickup,
      destination: destination,
      itemType: itemT,
      itemDescription: itemDesc,
      receiverName: receiverN,
      receiverPhone: receiverP,
      instructions: draftInstructions,
      paymentMethod: draftPaymentMethod,
      receiptUrl: draftReceiptUrl,
      restaurantId: draftRestaurantId,
      pickupLat: draftPickupLat,
      pickupLng: draftPickupLng,
      destinationLat: draftDestinationLat,
      destinationLng: draftDestinationLng,
      items: draftCartLines,
      promoCode: draftPromoCode,
    );

    _isSubmitting = false;

    if (response.success && response.data != null) {
      final newDelivery = response.data!;
      _deliveries.insert(0, newDelivery);
      _activeDelivery = newDelivery;
      _currentOtp = newDelivery.otpCode;
      clearDraft();
      notifyListeners();
      return newDelivery;
    } else {
      final errorMsg = response.message.isNotEmpty
          ? response.message
          : 'Failed to submit delivery request. Please check your network connection.';
      _errorMessage = errorMsg;
      notifyListeners();
      throw Exception(errorMsg);
    }
  }

  // Cancel delivery request (POST /api/v1/customer/deliveries/{id}/cancel)
  Future<bool> cancelDelivery(String deliveryId, {String? reason}) async {
    final response = await _deliveryService.cancelDelivery(deliveryId, reason: reason);
    if (response.success) {
      final index = _deliveries.indexWhere((d) => d.id == deliveryId);
      if (index != -1) {
        final updated = _deliveries[index].copyWith(
          status: AppConstants.statusCancelled,
          cancellationReason: reason ?? 'Cancelled by customer',
          updatedAt: DateTime.now(),
        );
        _deliveries[index] = updated;
        if (_activeDelivery?.id == deliveryId) {
          _activeDelivery = ongoingDeliveries.where((d) => d.id != deliveryId).isNotEmpty
              ? ongoingDeliveries.where((d) => d.id != deliveryId).first
              : null;
        }
      }
      notifyListeners();
      return true;
    }
    return false;
  }

  // Fetch real-time live map tracking (GET /api/v1/customer/deliveries/{id}/track)
  Future<LiveTrackingData?> fetchTracking(String deliveryId) async {
    final response = await _deliveryService.getLiveTracking(deliveryId);
    if (response.success && response.data != null) {
      _liveTrackingData = response.data;
      notifyListeners();
      return response.data;
    }
    return null;
  }

  // Fetch delivery OTP (GET /api/v1/customer/deliveries/{id}/otp)
  Future<String?> fetchDeliveryOtp(String deliveryId) async {
    final response = await _deliveryService.getDeliveryOtp(deliveryId);
    if (response.success && response.data != null && response.data!.isNotEmpty) {
      _currentOtp = response.data;
      notifyListeners();
      return response.data;
    }
    return null;
  }

  // Update the active delivery's status locally after the backend has confirmed it
  // (e.g. COMPLETED once the rider verified the OTP). Never invents rider or OTP data.
  void updateActiveStatus(String status) {
    if (_activeDelivery != null) {
      final index = _deliveries.indexWhere((d) => d.id == _activeDelivery!.id);
      final updated = _activeDelivery!.copyWith(
        status: status,
        updatedAt: DateTime.now(),
      );

      if (index != -1) {
        _deliveries[index] = updated;
      }
      _activeDelivery = updated;
      notifyListeners();
    }
  }

  Future<void> fetchDeliveryDetails(String id) async {
    final res = await _deliveryService.getDeliveryDetails(id);
    if (res.success && res.data != null) {
      _activeDelivery = res.data;
      final index = _deliveries.indexWhere((d) => d.id == id);
      if (index != -1) {
        _deliveries[index] = res.data!;
      }
    } else {
      // Fall back to the cached copy of this delivery only. Never pick a different
      // delivery, and don't crash when the list is empty.
      final cached = _deliveries.where((d) => d.id == id || d.trackingCode == id);
      if (cached.isNotEmpty) {
        _activeDelivery = cached.first;
      }
    }
    notifyListeners();
  }

  void setActiveDelivery(DeliveryModel? delivery) {
    _activeDelivery = delivery;
    notifyListeners();
  }
}
