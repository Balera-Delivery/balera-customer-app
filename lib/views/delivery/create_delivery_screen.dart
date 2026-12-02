import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/language_selector_sheet.dart';
import '../../core/widgets/partner_cover_image.dart';
import '../../models/checkout_quote.dart';
import '../../models/food_item_model.dart';
import '../../models/restaurant_model.dart';
import '../../providers/delivery_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/location_provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../services/location_service.dart';
import '../../services/storage_service.dart';
import 'destination_location_screen.dart';
import 'pickup_location_screen.dart';
import 'request_submitted_dialog.dart';

enum DeliveryCategory { food, other }

enum PaymentMethod { telebirr, cbe, awash }

class PaymentAccountInfo {
  final PaymentMethod method;
  final String title;
  final String accountNumber;
  final String accountHolder;
  final String iconAsset;
  final IconData fallbackIcon;
  final Color brandColor;
  final Color brandBgColor;

  const PaymentAccountInfo({
    required this.method,
    required this.title,
    required this.accountNumber,
    required this.accountHolder,
    required this.iconAsset,
    required this.fallbackIcon,
    required this.brandColor,
    required this.brandBgColor,
  });
}

class UploadedReceipt {
  final String fileName;
  final String fileSize;
  final String uploadedAt;
  final String? previewType;
  final String? receiptUrl;
  final Uint8List? fileBytes;
  final String? filePath;

  const UploadedReceipt({
    required this.fileName,
    required this.fileSize,
    required this.uploadedAt,
    this.previewType,
    this.receiptUrl,
    this.fileBytes,
    this.filePath,
  });
}

class CreateDeliveryScreen extends StatefulWidget {
  final DeliveryCategory? initialCategory;
  final String? initialItemType;

  const CreateDeliveryScreen({
    super.key,
    this.initialCategory,
    this.initialItemType,
  });

  @override
  State<CreateDeliveryScreen> createState() => _CreateDeliveryScreenState();
}

class _CreateDeliveryScreenState extends State<CreateDeliveryScreen> {
  // Step index: 0 = Service & Details, 1 = Pickup & Destination, 2 = Checkout & Payment
  int _currentStep = 0;

  DeliveryCategory _selectedCategory = DeliveryCategory.food;
  String _selectedItemType = 'Parcel / Box';

  late TextEditingController _pickupController;
  late TextEditingController _destinationController;
  final _itemDescriptionController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _foodSearchController = TextEditingController();

  double? _selectedPickupLat;
  double? _selectedPickupLng;
  double? _selectedDestLat;
  double? _selectedDestLng;
  double? _selectedFoodPrice;
  String? _selectedRestaurantName;
  String? _selectedRestaurantId;
  bool _isLocating = false;
  // Receiver set on step 2 (null = the logged-in customer)
  String? _receiverName;
  String? _receiverPhone;


  // Checkout State
  PaymentMethod? _selectedPaymentMethod;
  UploadedReceipt? _uploadedReceipt;
  bool _isPickingReceipt = false;
  bool _isSubmitting = false;

  // Server price quote: the ONLY source of prices shown at checkout.
  CheckoutQuote? _quote;
  bool _isLoadingQuote = false;
  String? _quoteError;
  final _promoController = TextEditingController();
  String? _appliedPromoCode;
  bool _showPromoField = false;

  final List<PaymentAccountInfo> _paymentAccounts = const [
    PaymentAccountInfo(
      method: PaymentMethod.telebirr,
      title: 'Telebirr',
      accountNumber: '0911 234 567',
      accountHolder: 'Balera Delivery Service',
      iconAsset: 'assets/icons/telebirr.png',
      fallbackIcon: Icons.phone_android_rounded,
      brandColor: Color(0xFF0070BA),
      brandBgColor: Color(0xFFEFF6FF),
    ),
    PaymentAccountInfo(
      method: PaymentMethod.cbe,
      title: 'Commercial Bank of Ethiopia (CBE)',
      accountNumber: '1000 4829 1948 2',
      accountHolder: 'Balera Logistics PLC',
      iconAsset: 'assets/icons/cbe.png',
      fallbackIcon: Icons.account_balance_rounded,
      brandColor: Color(0xFF6B21A8),
      brandBgColor: Color(0xFFFAF5FF),
    ),
    PaymentAccountInfo(
      method: PaymentMethod.awash,
      title: 'Awash Bank',
      accountNumber: '0130 4829 1048 00',
      accountHolder: 'Balera Logistics PLC',
      iconAsset: 'assets/icons/awash.png',
      fallbackIcon: Icons.savings_rounded,
      brandColor: Color(0xFF0D9488),
      brandBgColor: Color(0xFFF0FDFA),
    ),
  ];

  @override
  void initState() {
    super.initState();
    final deliveryProvider = context.read<DeliveryProvider>();
    _pickupController = TextEditingController(text: deliveryProvider.draftPickup ?? '');
    _destinationController = TextEditingController(text: deliveryProvider.draftDestination ?? '');

    if (widget.initialCategory != null) {
      _selectedCategory = widget.initialCategory!;
    } else if (deliveryProvider.draftItemDescription != null &&
        deliveryProvider.draftItemDescription!.isNotEmpty) {
      _itemDescriptionController.text = deliveryProvider.draftItemDescription!;
      _selectedCategory = deliveryProvider.draftItemType == 'Food & Groceries'
          ? DeliveryCategory.food
          : DeliveryCategory.other;
    } else {
      _selectedCategory = DeliveryCategory.food;
    }

    if (widget.initialItemType != null) {
      _selectedItemType = widget.initialItemType!;
      deliveryProvider.draftItemType = widget.initialItemType;
    }

    if (deliveryProvider.draftInstructions != null) {
      _instructionsController.text = deliveryProvider.draftInstructions!;
    }
    _receiverName = deliveryProvider.draftReceiverName;
    _receiverPhone = deliveryProvider.draftReceiverPhone;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final restaurantProvider = context.read<RestaurantProvider>();
      restaurantProvider.fetchRestaurants().then((_) {
        if (mounted &&
            _selectedCategory == DeliveryCategory.food &&
            restaurantProvider.restaurants.isNotEmpty) {
          // If customer already selected a dish or has dishes in cart, DO NOT overwrite with Green Caffe!
          if (restaurantProvider.selectedRestaurant == null) {
            restaurantProvider.selectRestaurant(restaurantProvider.restaurants.first).then((_) {
              if (mounted) _syncFromRestaurantProvider(restaurantProvider);
            });
          } else {
            _syncFromRestaurantProvider(restaurantProvider);
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _destinationController.dispose();
    _itemDescriptionController.dispose();
    _instructionsController.dispose();
    _foodSearchController.dispose();
    _promoController.dispose();
    super.dispose();
  }

  /// Asks the backend for the exact checkout price (food cart or package delivery).
  Future<void> _loadQuote({String? promoCode}) async {
    final isFood = _selectedCategory == DeliveryCategory.food;
    final lines = isFood ? context.read<RestaurantProvider>().cartLines : const <CartLineRequest>[];
    final deliveryService = context.read<DeliveryProvider>().deliveryService;
    final failedMessage = context.l10n.t('priceLoadFailed');

    setState(() {
      _isLoadingQuote = true;
      _quoteError = null;
    });

    final res = await deliveryService.getCheckoutQuote(items: lines, promoCode: promoCode);
    if (!mounted) return;

    setState(() {
      _isLoadingQuote = false;
      if (res.success && res.data != null) {
        _quote = res.data;
        // A rejected promo comes back with promoCode == null and a message.
        _appliedPromoCode = res.data!.promoCode;
      } else {
        _quote = null;
        _quoteError = res.message.isNotEmpty ? res.message : failedMessage;
      }
    });
  }

  void _goToStep(int step) {
    if (step < 0 || step > 2) return;
    setState(() => _currentStep = step);
  }

  // ---------------------------------------------------------------------------
  // Sync Data Helpers
  // ---------------------------------------------------------------------------
  void _syncFromRestaurantProvider(RestaurantProvider provider) {
    final restaurant = provider.selectedRestaurant;
    final food = provider.selectedFoodItem;
    final qty = provider.selectedQuantity;
    final cart = provider.cart;

    if (restaurant != null) {
      _selectedRestaurantName = restaurant.name;
      _selectedRestaurantId = restaurant.id;
      // Unknown restaurant location stays null; the backend fills it from the restaurant record.
      _selectedPickupLat = restaurant.latitude;
      _selectedPickupLng = restaurant.longitude;
      _pickupController.text = restaurant.address;

      if (cart.isNotEmpty) {
        _selectedFoodPrice = provider.totalCartPrice;
        _itemDescriptionController.text = provider.formattedDeliveryDescription;
      } else if (food != null) {
        _selectedFoodPrice = food.price * qty;
        final qtyPrefix = qty > 1 ? '${qty}x ' : '';
        _itemDescriptionController.text =
            '$qtyPrefix${food.name} (ETB ${(food.price * qty).toStringAsFixed(0)}) - ${restaurant.name}';
      } else {
        _selectedFoodPrice = 0.0;
        _itemDescriptionController.text = 'Food Delivery from ${restaurant.name}';
      }
    } else {
      _selectedRestaurantName = null;
      _selectedRestaurantId = null;
      _selectedPickupLat = null;
      _selectedPickupLng = null;
      _selectedFoodPrice = null;
      _pickupController.clear();
      _itemDescriptionController.clear();
    }
    if (mounted) setState(() {});
  }

  void _onCategorySelected(DeliveryCategory category) {
    setState(() {
      _selectedCategory = category;
      if (category == DeliveryCategory.food) {
        final restaurantProvider = context.read<RestaurantProvider>();
        if (restaurantProvider.selectedRestaurant != null) {
          _syncFromRestaurantProvider(restaurantProvider);
        } else if (restaurantProvider.restaurants.isNotEmpty) {
          restaurantProvider.selectRestaurant(restaurantProvider.restaurants.first).then((_) {
            if (mounted) _syncFromRestaurantProvider(restaurantProvider);
          });
        } else {
          restaurantProvider.fetchRestaurants().then((_) {
            if (mounted && restaurantProvider.restaurants.isNotEmpty && restaurantProvider.selectedRestaurant == null) {
              restaurantProvider.selectRestaurant(restaurantProvider.restaurants.first).then((_) {
                if (mounted) _syncFromRestaurantProvider(restaurantProvider);
              });
            }
          });
        }
      } else {
        _itemDescriptionController.clear();
        _pickupController.clear();
        _selectedFoodPrice = null;
        _selectedRestaurantName = null;
        _selectedRestaurantId = null;
        _selectedPickupLat = null;
        _selectedPickupLng = null;
      }
    });
  }

  void _openRestaurantPicker(BuildContext context) {
    final restaurantProvider = context.read<RestaurantProvider>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _RestaurantPickerSheet(
        onSelected: (restaurant) {
          Navigator.pop(ctx);
          restaurantProvider.selectRestaurant(restaurant).then((_) {
            if (mounted) {
              _foodSearchController.clear();
              _syncFromRestaurantProvider(restaurantProvider);
            }
          });
        },
      ),
    );
  }

  void _openPickupPicker() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const PickupLocationScreen()),
    );
    if (result != null && result.isNotEmpty && mounted) {
      final gps = _gpsPositionFor(result);
      setState(() {
        _pickupController.text = result;
        // Keep the real coordinates when the customer chose "use my current location"
        _selectedPickupLat = gps?.latitude;
        _selectedPickupLng = gps?.longitude;
      });
    }
  }

  /// Coordinates for an address chosen with "use my current location" in a picker screen.
  Position? _gpsPositionFor(String pickedAddress) {
    final loc = context.read<LocationProvider>();
    final pos = loc.currentPosition;
    return (pos != null && loc.currentAddress == pickedAddress) ? pos : null;
  }

  void _openDestinationPicker() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const DestinationLocationScreen()),
    );
    if (result != null && result.isNotEmpty && mounted) {
      final gps = _gpsPositionFor(result);
      setState(() {
        _destinationController.text = result;
        // A newly picked address replaces any earlier GPS point (kept only for "current location")
        _selectedDestLat = gps?.latitude;
        _selectedDestLng = gps?.longitude;
      });
    }
  }

  Future<void> _useCurrentGpsForDestination() async {
    setState(() => _isLocating = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.t('locationPermissionDenied')),
            ),
          );
        }
        return;
      }

      // Answers within ~10 s at most (recent last-known position is used instantly).
      final position = await LocationService.getBestPosition();
      if (position == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.t('gpsUnavailable'))),
          );
        }
        return;
      }
      if (mounted) {
        setState(() {
          _selectedDestLat = position.latitude;
          _selectedDestLng = position.longitude;
          _destinationController.text = LocationService.formatCoordinates(position.latitude, position.longitude);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.t('gpsDestinationSet')),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('GPS error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLocating = false);
    }
  }

  // ---------------------------------------------------------------------------
  // Step Navigation Validators
  // ---------------------------------------------------------------------------
  void _validateAndProceedFromStep1() {
    final isFood = _selectedCategory == DeliveryCategory.food;
    final restaurantProvider = context.read<RestaurantProvider>();

    if (isFood) {
      if (restaurantProvider.selectedRestaurant == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.t('selectPartnerFirst')),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (restaurantProvider.cart.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.t('selectDishFromMenu')),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      if (_itemDescriptionController.text.trim().isEmpty) {
        _itemDescriptionController.text =
            'Food order from ${restaurantProvider.selectedRestaurant!.name}';
      }
    } else {
      if (_itemDescriptionController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.t('describeItemRequired')),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
    }

    _goToStep(1);
  }

  void _validateAndProceedFromStep2() {
    final pickup = _pickupController.text.trim();
    final destination = _destinationController.text.trim();
    final itemDescription = _itemDescriptionController.text.trim();
    final instructions = _instructionsController.text.trim();

    if (_selectedCategory == DeliveryCategory.other && pickup.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.t('pickupRequired')),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (destination.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.t('destinationRequired')),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // The rider must be able to call someone on arrival.
    final receiver = _effectiveReceiver();
    if (receiver.phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.t('receiverPhoneRequired')),
          backgroundColor: AppColors.error,
        ),
      );
      _openReceiverSheet();
      return;
    }

    final deliveryProvider = context.read<DeliveryProvider>();
    deliveryProvider.setDraftDetails(
      pickup: pickup,
      destination: destination,
      receiverName: receiver.name,
      receiverPhone: receiver.phone,
      itemType: _selectedCategory == DeliveryCategory.food ? 'Food & Groceries' : _selectedItemType,
      itemDescription: itemDescription,
      instructions: instructions.isNotEmpty ? instructions : null,
      foodPrice: _selectedFoodPrice,
      restaurantName: _selectedRestaurantName,
      restaurantId: _selectedRestaurantId,
      // Send only real coordinates. Unknown = null, so the rider isn't sent to a made-up spot.
      pickupLat: _selectedPickupLat,
      pickupLng: _selectedPickupLng,
      destinationLat: _selectedDestLat,
      destinationLng: _selectedDestLng,
      replaceCoordinates: true,
    );
    // The real cart (dish IDs + quantities) is what the backend prices and saves.
    deliveryProvider.draftCartLines = _selectedCategory == DeliveryCategory.food
        ? context.read<RestaurantProvider>().cartLines
        : const <CartLineRequest>[];

    _goToStep(2);
    _loadQuote(promoCode: _appliedPromoCode);
  }

  // ---------------------------------------------------------------------------
  // Step 3 Checkout Helpers (Payment & Receipt)
  // ---------------------------------------------------------------------------
  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text.replaceAll(' ', '')));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text('$label ${context.l10n.copiedToClipboard}')),
          ],
        ),
        backgroundColor: const Color(0xFF1E293B),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onSelectPaymentMethod(PaymentAccountInfo account) {
    // Never show a transfer amount before the server has calculated it.
    if (_quote == null || _isLoadingQuote) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.t('waitForPrice'))),
      );
      return;
    }
    HapticFeedback.selectionClick();
    // The account details open inline under the chosen method (no pop-up).
    setState(() => _selectedPaymentMethod = account.method);
  }

  Future<void> _pickFromCamera() async {
    setState(() => _isPickingReceipt = true);
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? photo = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1280, // receipts stay readable; ~40% smaller upload than 1600px
        maxHeight: 1280,
        imageQuality: 80,
      );

      if (photo != null) {
        final bytes = await photo.readAsBytes();
        await _processPickedFile(photo.name, bytes, filePath: photo.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.t('cameraUnavailable')),
            backgroundColor: const Color(0xFFD97706),
          ),
        );
      }
      await _pickFromGallery();
    } finally {
      if (mounted) setState(() => _isPickingReceipt = false);
    }
  }

  Future<void> _pickFromGallery() async {
    setState(() => _isPickingReceipt = true);
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1280, // receipts stay readable; ~40% smaller upload than 1600px
        maxHeight: 1280,
        imageQuality: 80,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        await _processPickedFile(image.name, bytes, filePath: image.path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.t('galleryUnavailable')),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isPickingReceipt = false);
    }
  }

  Future<void> _processPickedFile(String fileName, Uint8List bytes, {String? filePath}) async {
    final ext = fileName.contains('.') ? fileName.split('.').last.toLowerCase() : 'jpg';
    final mimeType = (ext == 'png')
        ? 'image/png'
        : (ext == 'webp')
            ? 'image/webp'
            : (ext == 'pdf')
                ? 'application/pdf'
                : 'image/jpeg';

    final base64String = 'data:$mimeType;base64,${base64Encode(bytes)}';

    final sizeKb = bytes.lengthInBytes / 1024;
    final sizeStr = sizeKb > 1024
        ? '${(sizeKb / 1024).toStringAsFixed(2)} MB'
        : '${sizeKb.toStringAsFixed(1)} KB';

    setState(() {
      _uploadedReceipt = UploadedReceipt(
        fileName: fileName,
        fileSize: sizeStr,
        uploadedAt: DateFormat('hh:mm a, dd MMM yyyy').format(DateTime.now()),
        previewType: ext == 'pdf' ? 'PDF' : 'IMAGE',
        receiptUrl: base64String,
        fileBytes: bytes,
        filePath: filePath,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.t('receiptReadyToSubmit')),
        backgroundColor: const Color(0xFF16A34A),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showReceiptPreviewDialog() {
    if (_uploadedReceipt == null) return;

    final selectedMethodTitle = _selectedPaymentMethod != null
        ? _paymentAccounts.firstWhere((a) => a.method == _selectedPaymentMethod).title
        : 'Telebirr';

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: const BoxDecoration(
                  color: Color(0xFFF8FAFC),
                  border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.receipt_long_rounded, color: AppColors.primary, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.t('paymentReceipt'),
                              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppColors.textPrimary),
                            ),
                            Text(
                              'Target Method: $selectedMethodTitle',
                              style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 20, color: AppColors.textSecondary),
                      onPressed: () => Navigator.pop(ctx),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Container(
                  color: const Color(0xFF0F172A),
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: (_uploadedReceipt!.fileBytes != null)
                      ? InteractiveViewer(
                          panEnabled: true,
                          boundaryMargin: const EdgeInsets.all(20),
                          minScale: 0.8,
                          maxScale: 4.0,
                          child: Image.memory(
                            _uploadedReceipt!.fileBytes!,
                            fit: BoxFit.contain,
                          ),
                        )
                      : (_uploadedReceipt!.receiptUrl != null &&
                              _uploadedReceipt!.receiptUrl!.startsWith('http'))
                          ? InteractiveViewer(
                              panEnabled: true,
                              boundaryMargin: const EdgeInsets.all(20),
                              minScale: 0.8,
                              maxScale: 4.0,
                              child: Image.network(
                                _uploadedReceipt!.receiptUrl!,
                                fit: BoxFit.contain,
                              ),
                            )
                          : Center(
                              child: Text(
                                context.l10n.t('receiptDocumentReady'),
                                style: TextStyle(color: Colors.white70),
                              ),
                            ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _uploadedReceipt!.fileName,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: AppColors.textPrimary),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '${_uploadedReceipt!.fileSize} • ${_uploadedReceipt!.uploadedAt}',
                            style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Done', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleSubmitDelivery() async {
    if (_quote == null || _isLoadingQuote) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.t('waitForPrice'))),
      );
      return;
    }

    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.t('selectPaymentMethodFirst')),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_uploadedReceipt == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.t('uploadReceiptFirst')),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final deliveryProvider = context.read<DeliveryProvider>();
      final found = _paymentAccounts.firstWhere((a) => a.method == _selectedPaymentMethod);
      final paymentMethodName = found.title;

      final receiptUrl = _uploadedReceipt?.receiptUrl ?? '';

      deliveryProvider.draftPaymentMethod = paymentMethodName;
      deliveryProvider.draftReceiptUrl = receiptUrl;
      deliveryProvider.draftPromoCode = _appliedPromoCode;

      final newDelivery = await deliveryProvider.createDeliveryFromDraft();

      // Order saved: empty the cart so the next order starts fresh.
      if (mounted) context.read<RestaurantProvider>().clearCart();

      if (mounted) {
        showRequestSubmittedCardPopup(
          context,
          deliveryId: newDelivery.id,
          trackingCode: newDelivery.trackingCode,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to submit delivery: ${e.toString().replaceAll("Exception: ", "")}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  // ---------------------------------------------------------------------------
  // Build Screen
  // ---------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light, // white icons on the blue header
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        body: Column(
          children: [
            // Compact header: back, title, step label, language, progress
            _buildHeader(),

            // Content below header
            if (_currentStep == 0) ...[
              // Step 1: Clean seamless scrollable form
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                        child: _buildStep1ServiceAndDetails(),
                      ),
                    ),
                    _buildBottomActionBar(),
                  ],
                ),
              ),
            ] else if (_currentStep == 1) ...[
              // Step 2: Location selector
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                        child: _buildStep2Locations(),
                      ),
                    ),
                    _buildBottomActionBar(),
                  ],
                ),
              ),
            ] else ...[
              // Step 3: Checkout Card
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: _buildStep3Checkout(),
                    ),
                    _buildBottomActionBar(),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Shared design tokens for the 3-step Request Delivery flow
  // ---------------------------------------------------------------------------
  static const Color _ink = Color(0xFF0F172A);
  static const Color _slate = Color(0xFF475569);
  static const Color _muted = Color(0xFF64748B);
  static const Color _line = Color(0xFFE2E8F0);
  static const Color _primary = AppColors.primary;
  static const Color _primarySoft = Color(0xFFEAF2FF);
  static const Color _primaryLine = Color(0xFFBFD6FF);

  // ---------------------------------------------------------------------------
  // Blue header (same style as Home, Alerts and History):
  // back, title, "Step X of 3 · name", language, progress
  // ---------------------------------------------------------------------------
  Widget _buildHeader() {
    final topPadding = MediaQuery.of(context).padding.top;
    final stepTitles = [
      context.l10n.t('step1Title'),
      context.l10n.t('step2Title'),
      context.l10n.t('step3Title'),
    ];
    final glass = Colors.white.withValues(alpha: 0.16);
    final glassLine = Colors.white.withValues(alpha: 0.35);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(18, topPadding + 12, 18, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF004BE4), Color(0xFF005BF6), Color(0xFF1E67FF)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        boxShadow: [
          BoxShadow(color: Color(0x33005BF6), blurRadius: 18, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Semantics(
                button: true,
                label: context.l10n.back,
                child: InkWell(
                  onTap: () {
                    if (_currentStep > 0) {
                      _goToStep(_currentStep - 1);
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: glass,
                      border: Border.all(color: glassLine),
                    ),
                    child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.createDelivery,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${context.l10n.formatStep(_currentStep + 1, 3)} · ${stepTitles[_currentStep]}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.85)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => LanguageSelectorSheet.show(context),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  height: 36,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: glass,
                    border: Border.all(color: glassLine),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.language_rounded, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        context.watch<LanguageProvider>().currentLanguageShortCode,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(3, (index) {
              return Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  height: 4,
                  margin: EdgeInsets.only(right: index < 2 ? 6.0 : 0),
                  decoration: BoxDecoration(
                    color: index <= _currentStep ? Colors.white : Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // STEP 1: Food / Package switch, restaurant, menu (horizontal), your order
  // ---------------------------------------------------------------------------
  Widget _buildStep1ServiceAndDetails() {
    final isFood = _selectedCategory == DeliveryCategory.food;
    final restaurantProvider = context.watch<RestaurantProvider>();
    final selectedRestaurant = restaurantProvider.selectedRestaurant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildServiceSwitch(isFood),
        const SizedBox(height: 24),

        if (isFood) ...[
          _sectionTitle(context.l10n.t('restaurant')),
          const SizedBox(height: 10),
          _buildRestaurantRow(selectedRestaurant),
          const SizedBox(height: 24),
          _buildMenuSection(restaurantProvider, selectedRestaurant),
          if (restaurantProvider.cart.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildYourOrderSection(restaurantProvider),
          ],
        ] else ...[
          // ---------------- ORDER ANYTHING SECTION ----------------
          Text(
            context.l10n.t('itemCategory'),
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: AppConstants.itemTypes.map((type) {
              final isSelected = _selectedItemType == type;
              return ChoiceChip(
                label: Text(type),
                selected: isSelected,
                onSelected: (val) {
                  if (val) setState(() => _selectedItemType = type);
                },
                selectedColor: const Color(0xFFEFF6FF),
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: isSelected ? const Color(0xFF0052EA) : const Color(0xFFE2E8F0),
                  width: isSelected ? 1.5 : 1.0,
                ),
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  color: isSelected ? const Color(0xFF0052EA) : const Color(0xFF64748B),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 18),

          const Text(
            'Item Description *',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
            ),
            child: TextField(
              controller: _itemDescriptionController,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: context.l10n.t('whatAreYouSendingHint'),
                hintStyle: TextStyle(fontSize: 12.5, color: Color(0xFF94A3B8)),
                contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: InputBorder.none,
              ),
            ),
          ),
        ],

        const SizedBox(height: 22),

        const SizedBox(height: 10),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Step 1 building blocks
  // ---------------------------------------------------------------------------
  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _ink),
    );
  }

  /// Food / Package segmented control.
  Widget _buildServiceSwitch(bool isFood) {
    Widget segment({
      required String label,
      required IconData icon,
      required bool selected,
      required VoidCallback onTap,
    }) {
      return Expanded(
        child: Semantics(
          button: true,
          selected: selected,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: selected ? null : onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 44,
              decoration: BoxDecoration(
                color: selected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(11),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: _ink.withValues(alpha: 0.12),
                          blurRadius: 3,
                          offset: const Offset(0, 1),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 18, color: selected ? _primary : _slate),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                        color: selected ? _ink : _slate,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2F7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          segment(
            label: context.l10n.t('food'),
            icon: Icons.restaurant_rounded,
            selected: isFood,
            onTap: () => _onCategorySelected(DeliveryCategory.food),
          ),
          const SizedBox(width: 4),
          segment(
            label: context.l10n.t('package'),
            icon: Icons.inventory_2_outlined,
            selected: !isFood,
            onTap: () => _onCategorySelected(DeliveryCategory.other),
          ),
        ],
      ),
    );
  }

  /// One row for the current restaurant; tapping anywhere opens the picker.
  Widget _buildRestaurantRow(RestaurantModel? restaurant) {
    final subtitleParts = <String>[
      if (restaurant != null && restaurant.address.trim().isNotEmpty) restaurant.address.trim(),
      if (restaurant != null && restaurant.deliveryTime.trim().isNotEmpty) restaurant.deliveryTime.trim(),
    ];
    final bannerUrl = restaurant?.displayImage ?? restaurant?.banner;

    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: _line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openRestaurantPicker(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Prominent Partner Cover Banner (matches Admin Dashboard 1:1)
            SizedBox(
              height: 115,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PartnerCoverImage(
                    bannerUrl: bannerUrl,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.55),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.25),
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.sync_alt_rounded, size: 12.5, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(
                            context.l10n.t('change'),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (restaurant != null)
                    Positioned(
                      bottom: 8,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00C853),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          restaurant.status.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Partner name & details row
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          restaurant?.name ?? context.l10n.t('chooseRestaurant'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _ink),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          restaurant == null ? context.l10n.t('tapToSeePartners') : subtitleParts.join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, color: _slate),
                        ),
                      ],
                    ),
                  ),
                  if (restaurant != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, size: 14, color: Color(0xFFD97706)),
                          const SizedBox(width: 3),
                          Text(
                            restaurant.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF92400E),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyBox(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _line),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 13, color: _muted),
      ),
    );
  }

  /// Menu of the current restaurant: search + horizontally scrollable dish cards.
  Widget _buildMenuSection(RestaurantProvider provider, RestaurantModel? restaurant) {
    final foods = restaurant?.foods ?? const <FoodItemModel>[];
    final query = _foodSearchController.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? foods
        : foods.where((f) => f.name.toLowerCase().contains(query)).toList();

    Widget body;
    if (provider.isLoadingMenu) {
      body = const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    } else if (restaurant == null || foods.isEmpty) {
      body = _emptyBox(restaurant == null
          ? context.l10n.t('selectPartnerToSeeMenu')
          : context.l10n.t('noDishesForPartner'));
    } else if (filtered.isEmpty) {
      body = _emptyBox(context.l10n.t('noDishesFound'));
    } else {
      body = SizedBox(
        height: 210,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          itemCount: filtered.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (context, i) => _buildDishCard(provider, filtered[i]),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: _sectionTitle(context.l10n.t('menu'))),
            if (foods.isNotEmpty)
              Text(
                '${foods.length} ${context.l10n.t('dishes')}',
                style: const TextStyle(fontSize: 13, color: _slate),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (foods.isNotEmpty) ...[
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _line),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: _foodSearchController,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.search,
              style: const TextStyle(fontSize: 15, color: _ink),
              decoration: InputDecoration(
                hintText: context.l10n.t('searchDishesInPartner'),
                hintStyle: const TextStyle(fontSize: 14, color: _muted),
                prefixIcon: const Icon(Icons.search_rounded, size: 20, color: _muted),
                filled: false,
                isDense: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        body,
      ],
    );
  }

  /// Dish card used in the horizontal menu: image, name, price, Add or − qty +.
  Widget _buildDishCard(RestaurantProvider provider, FoodItemModel food) {
    final qty = provider.getFoodQuantityInCart(food.id);
    final inCart = qty > 0;
    final image = food.image;
    const placeholder = ColoredBox(
      color: Color(0xFFF1F5F9),
      child: Center(child: Icon(Icons.restaurant_rounded, color: Color(0xFF94A3B8), size: 28)),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 148,
      padding: EdgeInsets.all(inCart ? 7 : 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: inCart ? _primary : _line, width: inCart ? 2 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 88,
              width: double.infinity,
              child: image != null && image.isNotEmpty
                  ? AppNetworkImage(image, fit: BoxFit.cover, decodeWidth: 300, errorBuilder: (_) => placeholder)
                  : placeholder,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            food.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _ink),
          ),
          const SizedBox(height: 2),
          Text(
            'ETB ${NumberFormat('#,##0', 'en_US').format(food.price)}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _primary),
          ),
          const Spacer(),
          if (inCart)
            _qtyStepper(food, qty, expand: true)
          else
            SizedBox(
              height: 36,
              width: double.infinity,
              child: Material(
                color: _primarySoft,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  onTap: () => _addFood(food),
                  borderRadius: BorderRadius.circular(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.add_rounded, size: 18, color: _primary),
                      const SizedBox(width: 4),
                      Text(
                        context.l10n.t('add'),
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _primary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// − qty + control (36px tall, 36px round buttons).
  Widget _qtyStepper(FoodItemModel food, int qty, {bool expand = false}) {
    Widget roundButton({required IconData icon, required bool filled, required VoidCallback onTap, required String label}) {
      return Semantics(
        button: true,
        label: label,
        child: Material(
          color: filled ? _primary : const Color(0xFFDBEAFE),
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 36,
              height: 36,
              child: Icon(icon, size: 18, color: filled ? Colors.white : _primary),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: _primarySoft,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          roundButton(
            icon: Icons.remove_rounded,
            filled: false,
            label: 'Remove one ${food.name}',
            onTap: () => _removeFood(food.id),
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$qty',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _ink),
            ),
          ),
          roundButton(
            icon: Icons.add_rounded,
            filled: true,
            label: 'Add one ${food.name}',
            onTap: () => _addFood(food),
          ),
        ],
      ),
    );
  }

  void _addFood(FoodItemModel food) {
    HapticFeedback.selectionClick();
    final provider = context.read<RestaurantProvider>();
    final current = provider.selectedRestaurant;
    provider.addToCart(food);
    // addToCart may swap in the catalog copy of the same restaurant (without its menu);
    // keep the loaded menu on screen.
    if (current != null && provider.selectedRestaurant != current && provider.selectedRestaurant?.id == current.id) {
      provider.selectRestaurant(current);
    }
    _syncFromRestaurantProvider(provider);
  }

  void _removeFood(String foodId) {
    HapticFeedback.selectionClick();
    final provider = context.read<RestaurantProvider>();
    provider.removeFromCart(foodId);
    _syncFromRestaurantProvider(provider);
  }

  /// Everything in the cart, grouped by restaurant, plus "add from another restaurant".
  Widget _buildYourOrderSection(RestaurantProvider provider) {
    final groups = provider.cartItemsByPartner.entries.toList();
    final rows = <Widget>[];

    for (var g = 0; g < groups.length; g++) {
      final name = groups[g].key;
      final items = groups[g].value;
      final subtotal = items.fold(0.0, (sum, i) => sum + i.totalPrice);
      final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
      final initials = words.length >= 2
          ? '${words[0][0]}${words[1][0]}'.toUpperCase()
          : (words.isNotEmpty ? words[0][0].toUpperCase() : 'R');

      if (g > 0) rows.add(const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)));
      rows.add(Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: _primarySoft, shape: BoxShape.circle),
              child: Text(
                initials,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: _primary),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _ink),
              ),
            ),
            Text(
              'ETB ${NumberFormat('#,##0', 'en_US').format(subtotal)}',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _slate),
            ),
          ],
        ),
      ));
      for (final item in items) {
        rows.add(Padding(
          padding: const EdgeInsets.fromLTRB(56, 6, 14, 6),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.food.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: _ink),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'ETB ${NumberFormat('#,##0', 'en_US').format(item.food.price)}',
                      style: const TextStyle(fontSize: 13, color: _slate),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _qtyStepper(item.food, item.quantity),
            ],
          ),
        ));
      }
      rows.add(const SizedBox(height: 8));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _sectionTitle(context.l10n.t('yourOrderSelection')),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _line),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: rows),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 48,
          width: double.infinity,
          child: Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: _primaryLine, width: 1.5),
            ),
            child: InkWell(
              onTap: () => _openRestaurantPicker(context),
              borderRadius: BorderRadius.circular(14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.add_rounded, size: 18, color: _primary),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      context.l10n.t('addFromAnotherRestaurant'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // STEP 2: Route (pickup -> drop-off), receiver, note for the rider
  // ---------------------------------------------------------------------------
  InputDecoration _fieldDecoration(String hint) {
    OutlineInputBorder border(Color color, [double width = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color, width: width),
        );
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 14, color: _muted),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: border(_line),
      enabledBorder: border(_line),
      focusedBorder: border(_primary, 1.5),
    );
  }

  Widget _smallLabel(String text) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _slate, letterSpacing: 0.6),
    );
  }

  Widget _outlineAction({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
    bool busy = false,
    bool filled = false, // solid blue button (e.g. "My location")
  }) {
    final iconColor = filled ? Colors.white : _primary;
    return SizedBox(
      height: 44,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          foregroundColor: filled ? Colors.white : _ink,
          backgroundColor: filled ? _primary : null,
          disabledForegroundColor: filled ? Colors.white : null,
          disabledBackgroundColor: filled ? _primary.withValues(alpha: 0.85) : null,
          side: BorderSide(color: filled ? _primary : _line),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            busy
                ? SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: iconColor))
                : Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Name/phone the rider will call: the receiver set on this screen, otherwise the customer.
  ({String name, String phone, bool isMe}) _effectiveReceiver() {
    final user = StorageService.getUser();
    final myName = user?.fullName.trim() ?? '';
    final myPhone = user?.phoneNumber.trim() ?? '';
    final name = (_receiverName ?? '').trim();
    final phone = (_receiverPhone ?? '').trim();
    if (phone.isEmpty) return (name: myName, phone: myPhone, isMe: true);
    return (name: name.isEmpty ? myName : name, phone: phone, isMe: phone == myPhone);
  }

  Widget _buildStep2Locations() {
    final isFood = _selectedCategory == DeliveryCategory.food;
    final restaurantProvider = context.watch<RestaurantProvider>();

    // Food: every restaurant in the cart is a pickup stop (set automatically).
    final pickupStops = <({String name, String address})>[];
    if (isFood) {
      for (final name in restaurantProvider.cartItemsByPartner.keys) {
        final r = restaurantProvider.findRestaurantByIdOrName(name);
        pickupStops.add((name: name, address: r?.address ?? ''));
      }
      if (pickupStops.isEmpty && restaurantProvider.selectedRestaurant != null) {
        final r = restaurantProvider.selectedRestaurant!;
        pickupStops.add((name: r.name, address: r.address));
      }
    }

    final receiver = _effectiveReceiver();
    final initials = receiver.name
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();

    Widget pickupMarker() => Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: Color(0xFFDCFCE7), shape: BoxShape.circle),
          child: Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(color: Color(0xFF15803D), shape: BoxShape.circle),
          ),
        );

    final pickupContent = isFood
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _smallLabel(pickupStops.length > 1
                  ? context.l10n.t('pickupStops').replaceAll('{count}', '${pickupStops.length}')
                  : context.l10n.t('pickup')),
              const SizedBox(height: 4),
              for (final stop in pickupStops) ...[
                Text(
                  stop.name,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _ink),
                ),
                if (stop.address.trim().isNotEmpty)
                  Text(stop.address, style: const TextStyle(fontSize: 13, color: _slate)),
                const SizedBox(height: 6),
              ],
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  border: Border.all(color: const Color(0xFFBBF7D0)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  context.l10n.t('restaurantPickupAuto'),
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF15803D)),
                ),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _smallLabel(context.l10n.t('pickup')),
              const SizedBox(height: 8),
              TextField(
                controller: _pickupController,
                style: const TextStyle(fontSize: 15, color: _ink),
                decoration: _fieldDecoration(context.l10n.t('pickupAddressHint')),
              ),
              const SizedBox(height: 8),
              _outlineAction(
                icon: Icons.map_outlined,
                label: context.l10n.t('pickOnMap'),
                onTap: _openPickupPicker,
              ),
            ],
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // ---- Route ----
        _sectionTitle(context.l10n.t('route')),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _line),
          ),
          child: Column(
            children: [
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 24,
                      child: Column(
                        children: [
                          pickupMarker(),
                          Expanded(
                            child: Container(
                              width: 2,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              color: const Color(0xFFCBD5E1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: pickupContent,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 24,
                    child: Icon(Icons.location_on_rounded, color: Color(0xFFDC2626), size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _smallLabel(context.l10n.t('dropOff')),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _destinationController,
                          style: const TextStyle(fontSize: 15, color: _ink),
                          decoration: _fieldDecoration(context.l10n.t('destinationAddressHint')),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _outlineAction(
                                icon: Icons.my_location_rounded,
                                label: context.l10n.t('myLocation'),
                                busy: _isLocating,
                                filled: true,
                                onTap: _isLocating ? null : _useCurrentGpsForDestination,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _outlineAction(
                                icon: Icons.map_outlined,
                                label: context.l10n.t('pickOnMap'),
                                onTap: _openDestinationPicker,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // ---- Who receives it? ----
        _sectionTitle(context.l10n.t('whoReceives')),
        const SizedBox(height: 10),
        Material(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: receiver.phone.isEmpty ? AppColors.error : _line),
          ),
          child: InkWell(
            onTap: _openReceiverSheet,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: _primarySoft, shape: BoxShape.circle),
                    child: initials.isEmpty
                        ? const Icon(Icons.person_rounded, color: _primary)
                        : Text(
                            initials,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _primary),
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            text: receiver.name.isEmpty ? context.l10n.receiverName : receiver.name,
                            children: [
                              if (receiver.isMe)
                                TextSpan(
                                  text: ' (${context.l10n.t('you')})',
                                  style: const TextStyle(fontWeight: FontWeight.w500, color: _slate),
                                ),
                            ],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _ink),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          receiver.phone.isEmpty ? context.l10n.t('addReceiverPhone') : receiver.phone,
                          style: TextStyle(
                            fontSize: 13,
                            color: receiver.phone.isEmpty ? AppColors.error : _slate,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.t('change'),
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _primary),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          context.l10n.t('riderCallsReceiver'),
          style: const TextStyle(fontSize: 12, color: _muted),
        ),

        const SizedBox(height: 24),

        // ---- Fee info ----
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: _primarySoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline_rounded, size: 18, color: Color(0xFF0047BA)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context.l10n.t('feeShownNextStep'),
                  style: const TextStyle(fontSize: 13, height: 1.45, color: Color(0xFF0047BA)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Bottom sheet to send the order to someone else (name + phone), or back to "me".
  Future<void> _openReceiverSheet() async {
    final current = _effectiveReceiver();
    final nameCtrl = TextEditingController(text: current.name);
    final phoneCtrl = TextEditingController(text: current.phone);
    final formKey = GlobalKey<FormState>();

    final result = await showModalBottomSheet<({String name, String phone})>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        final user = StorageService.getUser();
        return Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + MediaQuery.of(ctx).viewInsets.bottom),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(color: const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ctx.l10n.t('whoReceives'),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: _ink),
                ),
                const SizedBox(height: 4),
                Text(ctx.l10n.t('riderCallsReceiver'), style: const TextStyle(fontSize: 13, color: _slate)),
                const SizedBox(height: 16),
                TextFormField(
                  controller: nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: _fieldDecoration(ctx.l10n.receiverName),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: _fieldDecoration(ctx.l10n.receiverPhone),
                  validator: (v) {
                    final digits = (v ?? '').replaceAll(RegExp(r'[^0-9]'), '');
                    if (digits.isEmpty) return ctx.l10n.t('receiverPhoneRequired');
                    if (digits.length < 9 || digits.length > 13) return ctx.l10n.t('phoneInvalid');
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() != true) return;
                    Navigator.pop(ctx, (name: nameCtrl.text.trim(), phone: phoneCtrl.text.trim()));
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    backgroundColor: _primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(ctx.l10n.save, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
                if (user != null && user.phoneNumber.trim().isNotEmpty && !current.isMe) ...[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, (name: '', phone: '')),
                    child: Text(
                      ctx.l10n.t('sendToMe'),
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _primary),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );

    if (result != null && mounted) {
      setState(() {
        _receiverName = result.phone.isEmpty ? null : result.name;
        _receiverPhone = result.phone.isEmpty ? null : result.phone;
      });
    }
  }

  // ---------------------------------------------------------------------------
  // STEP 3: CHECKOUT CARD (The Final Step!)
  // Order & Delivery Details card is REMOVED as explicitly requested.
  // ---------------------------------------------------------------------------
  Widget _buildStep3Checkout() {
    // All prices come from the server quote (no prices are calculated in the app).
    final currencyFormatter = NumberFormat("#,##0.00", "en_US");

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---- Order summary (server quote) + promo ----
          _sectionTitle(context.l10n.t('orderSummary')),
          const SizedBox(height: 10),
          _buildQuoteBreakdown(currencyFormatter),
          const SizedBox(height: 10),
          _buildPromoCodeField(),

          const SizedBox(height: 24),

          // ---- Pay with: the chosen method shows its transfer details inline ----
          _sectionTitle(context.l10n.t('payWith')),
          const SizedBox(height: 10),
          for (final account in _paymentAccounts) ...[
            _buildPaymentOption(account, currencyFormatter),
            const SizedBox(height: 10),
          ],

          const SizedBox(height: 14),

          // ---- Payment receipt ----
          _sectionTitle(context.l10n.paymentReceiptSlip),
          const SizedBox(height: 10),
          if (_uploadedReceipt == null) _buildReceiptUploadBox() else _buildAttachedReceipt(),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.lock_outline_rounded, size: 16, color: _slate),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.t('orderStartsAfterVerify'),
                  style: const TextStyle(fontSize: 12, color: _slate),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(PaymentAccountInfo account, NumberFormat currency) {
    final isSelected = _selectedPaymentMethod == account.method;
    final total = _quote?.total;

    final header = InkWell(
      onTap: () => _onSelectPaymentMethod(account),
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 60,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: account.brandBgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(account.fallbackIcon, color: account.brandColor, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  account.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: _ink,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? _primary : const Color(0xFFCBD5E1),
                    width: isSelected ? 6 : 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return Semantics(
      selected: isSelected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? _primary : _line, width: isSelected ? 1.5 : 1),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            children: [
              header,
              if (isSelected)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8FAFC),
                    border: Border(top: BorderSide(color: _line)),
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(text: '1. ', style: TextStyle(fontWeight: FontWeight.w700, color: _ink)),
                            TextSpan(
                              text: context.l10n
                                  .t('sendAmountTo')
                                  .replaceAll('{amount}', total == null ? '…' : 'ETB ${currency.format(total)}'),
                            ),
                          ],
                        ),
                        style: const TextStyle(fontSize: 13, color: Color(0xFF334155), height: 1.4),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: _line),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SelectableText(
                                    account.accountNumber,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: _ink,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(account.accountHolder, style: const TextStyle(fontSize: 12, color: _slate)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () => _copyToClipboard(account.accountNumber, account.title),
                              icon: const Icon(Icons.copy_rounded, size: 16),
                              label: Text(context.l10n.t('copy')),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(0, 40),
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                foregroundColor: _primary,
                                backgroundColor: _primarySoft,
                                side: const BorderSide(color: _primaryLine),
                                textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text.rich(
                        TextSpan(
                          children: [
                            const TextSpan(text: '2. ', style: TextStyle(fontWeight: FontWeight.w700, color: _ink)),
                            TextSpan(text: context.l10n.t('uploadReceiptBelow')),
                          ],
                        ),
                        style: const TextStyle(fontSize: 13, color: Color(0xFF334155), height: 1.4),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReceiptUploadBox() {
    Widget pickButton(IconData icon, String label, VoidCallback onTap) {
      return Expanded(
        child: OutlinedButton.icon(
          onPressed: _isPickingReceipt ? null : onTap,
          icon: Icon(icon, size: 18, color: _primary),
          label: Text(label),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(0, 46),
            foregroundColor: _ink,
            side: const BorderSide(color: _line),
            textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primaryLine, width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(color: _primarySoft, shape: BoxShape.circle),
            child: _isPickingReceipt
                ? const Padding(
                    padding: EdgeInsets.all(14),
                    child: CircularProgressIndicator(strokeWidth: 2.2, color: _primary),
                  )
                : const Icon(Icons.upload_rounded, color: _primary, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.t('addYourReceipt'),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _ink),
          ),
          const SizedBox(height: 3),
          Text(
            context.l10n.t('receiptScreenshotHint'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: _slate),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              pickButton(Icons.photo_camera_outlined, context.l10n.camera, _pickFromCamera),
              const SizedBox(width: 10),
              pickButton(Icons.photo_library_outlined, context.l10n.gallery, _pickFromGallery),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAttachedReceipt() {
    final receipt = _uploadedReceipt!;
    final bytes = receipt.fileBytes;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 56,
              height: 56,
              child: bytes != null
                  ? Image.memory(bytes, fit: BoxFit.cover, cacheWidth: 168)
                  : const ColoredBox(
                      color: Color(0xFFF0FDF4),
                      child: Icon(Icons.receipt_long_rounded, color: Color(0xFF15803D)),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.check_circle_rounded, size: 16, color: Color(0xFF15803D)),
                    const SizedBox(width: 4),
                    Text(
                      context.l10n.t('attached'),
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF15803D)),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  receipt.fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _ink),
                ),
                Text(receipt.fileSize, style: const TextStyle(fontSize: 12, color: _slate)),
              ],
            ),
          ),
          TextButton(
            onPressed: _showReceiptPreviewDialog,
            style: TextButton.styleFrom(minimumSize: const Size(44, 44), foregroundColor: _primary),
            child: Text(context.l10n.t('view'), style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
          IconButton(
            tooltip: context.l10n.t('removeReceipt'),
            onPressed: () => setState(() => _uploadedReceipt = null),
            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Checkout price breakdown (server quote) & promo code
  // ---------------------------------------------------------------------------
  Widget _buildQuoteBreakdown(NumberFormat currency) {
    final l10n = context.l10n;
    final quote = _quote;

    Widget priceRow(String label, String value, {Color? color}) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(label, style: const TextStyle(fontSize: 14, color: _slate))),
            const SizedBox(width: 8),
            Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: color ?? _slate)),
          ],
        ),
      );
    }

    const divider = Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
    );

    Widget body;
    if (_isLoadingQuote) {
      body = Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2.2, color: _primary),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(l10n.t('calculatingPrice'), style: const TextStyle(fontSize: 14, color: _slate)),
            ),
          ],
        ),
      );
    } else if (quote == null) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _quoteError ?? l10n.t('priceLoadFailed'),
            style: const TextStyle(fontSize: 14, color: AppColors.error, height: 1.4),
          ),
          const SizedBox(height: 6),
          TextButton.icon(
            onPressed: () => _loadQuote(promoCode: _appliedPromoCode),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: Text(l10n.t('tryAgain')),
          ),
        ],
      );
    } else {
      final multiRestaurant = quote.restaurants.length > 1;
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dishes grouped by restaurant (one cart, possibly several hotels)
          for (var i = 0; i < quote.restaurants.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.storefront_rounded, size: 16, color: _primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    quote.restaurants[i].name,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _ink),
                  ),
                ),
                if (multiRestaurant)
                  Text(
                    'ETB ${currency.format(quote.restaurants[i].subtotal)}',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _slate),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            for (final line in quote.restaurants[i].items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${line.quantity} × ${line.name}',
                        style: const TextStyle(fontSize: 14, color: Color(0xFF334155)),
                      ),
                    ),
                    Text(
                      'ETB ${currency.format(line.subtotal)}',
                      style: const TextStyle(fontSize: 14, color: Color(0xFF334155)),
                    ),
                  ],
                ),
              ),
          ],
          if (quote.isFood) ...[
            divider,
            priceRow(l10n.subtotal, 'ETB ${currency.format(quote.subtotal)}'),
          ],
          priceRow(l10n.deliveryFee, 'ETB ${currency.format(quote.deliveryFee)}'),
          if (quote.extraStops > 0)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                l10n
                    .t('extraStopsNote')
                    .replaceAll('{count}', '${quote.extraStops}')
                    .replaceAll('{fee}', quote.extraStopFee.toStringAsFixed(0)),
                style: const TextStyle(fontSize: 12, color: _muted, height: 1.3),
              ),
            ),
          if (quote.discount > 0)
            priceRow(
              '${l10n.t('discountLabel')}${quote.promoCode != null ? ' (${quote.promoCode})' : ''}',
              '− ETB ${currency.format(quote.discount)}',
              color: const Color(0xFF15803D),
            ),
          divider,
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  l10n.t('total'),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _ink),
                ),
              ),
              Text(
                'ETB ${currency.format(quote.total)}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _primary),
              ),
            ],
          ),
        ],
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _line),
      ),
      child: body,
    );
  }

  Widget _buildPromoCodeField() {
    final l10n = context.l10n;
    final applied = _appliedPromoCode;
    final rejectedMessage = (_quote?.promoRejected ?? false) ? _quote!.promoMessage : null;

    if (applied != null) {
      return Container(
        height: 52,
        padding: const EdgeInsets.only(left: 14, right: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFBBF7D0)),
        ),
        child: Row(
          children: [
            const Icon(Icons.local_offer_rounded, size: 18, color: Color(0xFF15803D)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${l10n.t('promoApplied')}: $applied',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF166534)),
              ),
            ),
            TextButton(
              onPressed: _isLoadingQuote
                  ? null
                  : () {
                      _promoController.clear();
                      setState(() => _appliedPromoCode = null);
                      _loadQuote();
                    },
              style: TextButton.styleFrom(minimumSize: const Size(44, 44), foregroundColor: const Color(0xFF166534)),
              child: Text(l10n.t('remove'), style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      );
    }

    // Collapsed: one quiet row. Opens the field when tapped (or when a code was rejected).
    if (!_showPromoField && rejectedMessage == null) {
      return Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: _line),
        ),
        child: InkWell(
          onTap: () => setState(() => _showPromoField = true),
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            height: 48,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  const Icon(Icons.local_offer_outlined, size: 18, color: _primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.t('addPromoCode'),
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: _ink),
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: _muted),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _promoController,
                autofocus: rejectedMessage == null,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _applyPromo(),
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: _ink),
                decoration: _fieldDecoration(l10n.t('promoCodeHint')).copyWith(
                  prefixIcon: const Icon(Icons.local_offer_outlined, size: 18, color: _primary),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _isLoadingQuote ? null : _applyPromo,
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                // The app theme makes buttons full-width; inside this Row that would mean
                // infinite width and break the whole checkout layout. Size to content instead.
                minimumSize: const Size(0, 48),
                padding: const EdgeInsets.symmetric(horizontal: 18),
              ),
              child: Text(l10n.t('applyPromo'), style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
        if (rejectedMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(rejectedMessage, style: const TextStyle(fontSize: 12, color: AppColors.error)),
          ),
      ],
    );
  }

  void _applyPromo() {
    final code = _promoController.text.trim();
    if (code.isEmpty || _isLoadingQuote) return;
    FocusScope.of(context).unfocus();
    _loadQuote(promoCode: code);
  }

  Widget _buildBottomActionBar() {
    final cart = context.watch<RestaurantProvider>();
    final showCartSummary = _currentStep == 0 &&
        _selectedCategory == DeliveryCategory.food &&
        cart.totalCartCount > 0;

    final primaryLabel = _currentStep == 2
        ? context.l10n.t('placeOrder')
        : _currentStep == 1
            ? context.l10n.t('reviewOrder')
            : context.l10n.continueText;
    final primaryButton = ElevatedButton(
      onPressed: _isSubmitting
          ? null
          : () {
              if (_currentStep == 0) {
                _validateAndProceedFromStep1();
              } else if (_currentStep == 1) {
                _validateAndProceedFromStep2();
              } else {
                _handleSubmitDelivery();
              }
            },
      style: ElevatedButton.styleFrom(
        // The app theme makes buttons full-width; inside this Row they must size normally.
        minimumSize: const Size(0, 52),
        backgroundColor: _currentStep == 2 ? const Color(0xFF15803D) : _primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      child: _isSubmitting
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    primaryLabel,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _currentStep == 2 ? Icons.check_rounded : Icons.arrow_forward_rounded,
                  size: 18,
                ),
              ],
            ),
    );

    return Container(
      padding: EdgeInsets.fromLTRB(20, 14, 20, 14 + MediaQuery.of(context).padding.bottom),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: _line)),
      ),
      child: Row(
        children: [
          if (showCartSummary) ...[
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n
                        .t(cart.distinctPartnerCount == 1 ? 'cartSummaryLineOne' : 'cartSummaryLine')
                        .replaceAll('{count}', '${cart.totalCartCount}')
                        .replaceAll('{partners}', '${cart.distinctPartnerCount}'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: _slate),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'ETB ${NumberFormat('#,##0', 'en_US').format(cart.totalCartPrice)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: _ink),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            primaryButton,
          ] else if (_currentStep > 0) ...[
            // Steps 2 and 3 share one layout: Back (1/3) + primary button (2/3), same size on both.
            Expanded(
              child: OutlinedButton(
                onPressed: _isSubmitting ? null : () => _goToStep(_currentStep - 1),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 52),
                  foregroundColor: _ink,
                  side: const BorderSide(color: Color(0xFFCBD5E1), width: 1.5),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.chevron_left_rounded, size: 20),
                    const SizedBox(width: 2),
                    Flexible(
                      child: Text(
                        context.l10n.back,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(flex: 2, child: primaryButton),
          ] else ...[
            Expanded(child: primaryButton),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Restaurant Picker Bottom Sheet (Browse all hotels in Bale Robe)
// ---------------------------------------------------------------------------
class _RestaurantPickerSheet extends StatefulWidget {
  final ValueChanged<RestaurantModel> onSelected;

  const _RestaurantPickerSheet({required this.onSelected});

  @override
  State<_RestaurantPickerSheet> createState() => _RestaurantPickerSheetState();
}

class _RestaurantPickerSheetState extends State<_RestaurantPickerSheet> {
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final restaurantProvider = context.watch<RestaurantProvider>();
    final restaurants = restaurantProvider.restaurants;

    final query = _searchCtrl.text.toLowerCase().trim();
    final filtered = restaurants.where((r) {
      return query.isEmpty ||
          r.name.toLowerCase().contains(query) ||
          r.address.toLowerCase().contains(query);
    }).toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.78,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFCBD5E1),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.t('exploreHotels'),
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                    ),
                    Text(context.l10n.t('verifiedPartnersBaleRobe'), style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: context.l10n.t('searchHotelHint'),
                hintStyle: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.primary, size: 20),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                filled: true,
                fillColor: const Color(0xFFF8FAFC),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: restaurantProvider.isLoading && filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: AppColors.primary),
                        SizedBox(height: 12),
                        Text(
                          context.l10n.t('loadingHotels'),
                          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  )
                : filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.storefront_outlined, size: 40, color: AppColors.textMuted),
                            const SizedBox(height: 8),
                            Text(context.l10n.t('noHotelsFound'), style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 8),
                            TextButton.icon(
                              onPressed: () => restaurantProvider.fetchRestaurants(),
                              icon: const Icon(Icons.refresh_rounded, size: 18),
                              label: Text(context.l10n.t('reloadHotels')),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final item = filtered[i];
                      final isCurrent = restaurantProvider.selectedRestaurant?.id == item.id;

                      return InkWell(
                        onTap: () => widget.onSelected(item),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isCurrent ? const Color(0xFFF0F9FF) : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isCurrent ? AppColors.primary : const Color(0xFFE2E8F0),
                              width: isCurrent ? 1.5 : 1.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox(
                                  width: 54,
                                  height: 54,
                                  child: PartnerCoverImage(
                                    bannerUrl: item.displayImage ?? item.banner,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.name,
                                            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                                          ),
                                        ),
                                        if (isCurrent)
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary,
                                              borderRadius: BorderRadius.circular(5),
                                            ),
                                            child: Text(context.l10n.t('selected'), style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Colors.white)),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item.address,
                                      style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        const Icon(Icons.star_rounded, size: 12, color: Color(0xFFEAB308)),
                                        const SizedBox(width: 2),
                                        Text('${item.rating}', style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700)),
                                        const SizedBox(width: 6),
                                        Text('• ${item.foods.length} dishes', style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
