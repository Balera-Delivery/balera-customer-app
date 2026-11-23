import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'app_localizations_more.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'), // English
    Locale('om'), // Afaan Oromoo
    Locale('am'), // Amharic
  ];

  static final Map<String, Map<String, String>> _localizedValues = {
    // =========================================================================
    // ENGLISH
    // =========================================================================
    'en': {
      // General / Brand
      'appName': 'Balera Delivery',
      'tagline': 'Fast, Reliable & Secure Deliveries',
      'selectLanguage': 'Select Language',
      'chooseLanguageDesc': 'Choose your preferred language for the application',
      'language': 'Language',
      'english': 'English',
      'afaanOromo': 'Afaan Oromoo',
      'amharic': 'አማርኛ',
      'sloganEn': 'From Bale, Delivered Smart.',
      'sloganOm': 'Baale Irraa, Sirnaan Geessina.',

      // Navigation Tabs
      'home': 'Home',
      'orders': 'Orders',
      'deliveries': 'Deliveries',
      'myDeliveries': 'My Deliveries',
      'alerts': 'Alerts',
      'notifications': 'Notifications',
      'account': 'Account',
      'profile': 'Profile',
      'settingsAndProfile': 'Settings & Profile',

      // Greetings
      'goodMorning': 'Good morning,',
      'goodAfternoon': 'Good afternoon,',
      'goodEvening': 'Good evening,',

      // Auth
      'welcomeBack': 'Welcome Back',
      'loginSubtitle': 'Login to continue to your account',
      'createAccount': 'Create Account',
      'registerSubtitle': 'Fill in your details to get started',
      'fullName': 'Full Name',
      'enterFullName': 'Enter your full name',
      'phoneNumber': 'Phone Number',
      'enterPhoneNumber': 'Enter your phone number',
      'password': 'Password',
      'enterPassword': 'Enter your password',
      'confirmPassword': 'Confirm Password',
      'forgotPassword': 'Forgot Password?',
      'login': 'Sign In',
      'register': 'Sign Up',
      'alreadyHaveAccount': 'Already have an account?',
      'dontHaveAccount': "Don't have an account?",
      'logout': 'Log Out',
      'logoutSubtitle': 'Sign out of this device session safely',
      'deleteAccount': 'Delete account',
      'deleteAccountTitle': 'Delete your account permanently',
      'deleteAccountIntro': 'This cannot be undone. You will be signed out and will not be able to sign in to this account again. You can create a new account later with the same phone number.',
      'deleteAccountRemovedTitle': 'What we delete',
      'deleteAccountRemovedBody': 'Your name, phone number, email, address, notifications, and the receiver names, phone numbers and addresses in your past orders.',
      'deleteAccountKeptTitle': 'What we keep',
      'deleteAccountKeptBody': 'Anonymous order and payment records (amounts, dishes, receipts) that we must keep for accounting and rider payments. They are no longer linked to your name or phone.',
      'deleteAccountPasswordLabel': 'Enter your password to confirm',
      'deleteAccountPasswordRequired': 'Please enter your password.',
      'deleteAccountButton': 'Delete my account',
      'deleteAccountConfirmTitle': 'Delete account?',
      'deleteAccountConfirmMessage': 'Your account and personal data will be deleted permanently. This cannot be undone.',
      'deleteAccountDone': 'Your account has been deleted.',
      'logoutConfirmTitle': 'Log Out of Balera?',
      'logoutConfirmMessage': 'Are you sure you want to log out of your account?',
      'verifiedCustomer': 'Verified Customer',
      'resetPassword': 'Reset Password',
      'requestSent': 'Request Sent',
      'backToSignIn': 'Back to Sign In',
      'forgotYourPassword': 'Forgot Your Password?',
      'forgotPasswordPrompt': 'Enter your phone number and we will help you recover access to your account.',

      // Splash / Onboarding
      'splashTitle1': 'Fast & Smart Delivery',
      'splashDesc1': 'Send and receive packages anywhere across Bale quickly, reliably, and with complete peace of mind.',
      'splashTitle2': 'Real-Time Tracking',
      'splashDesc2': 'Track your assigned rider live on the map from pickup to your doorstep with guaranteed prompt arrival.',
      'splashTitle3': 'Secure OTP Handover',
      'splashDesc3': 'Direct rider communication and instant OTP verification for a 100% safe, verified doorstep delivery.',
      'skip': 'Skip',
      'getStarted': 'Get Started',
      'next': 'Next',

      // Home Services & Hero
      'services': 'Services',
      'ourServices': 'Our Services',
      'servicesSubtitle': 'Fast pickup & on-demand courier in Bale Robe',
      'food': 'Food',
      'parcel': 'Parcel',
      'ecommerce': 'Ecommerce',
      'comingSoon': 'Coming Soon',
      'ecommerceComingSoonTitle': 'Ecommerce Marketplace Coming Soon',
      'ecommerceComingSoonDesc': 'We are partnering with trusted local stores across Bale Robe to bring you online shopping with swift doorstep delivery.',
      'comingSoonFeature1Title': 'Bale Robe Retailers',
      'comingSoonFeature1Desc': 'Shop fashion, essentials, stationery, cosmetics & daily goods directly from local shops.',
      'comingSoonFeature2Title': 'Same-Day Courier',
      'comingSoonFeature2Desc': 'Order items and get them delivered to your doorstep in minutes with live tracking.',
      'comingSoonFeature3Title': 'Telebirr & CBE Birr',
      'comingSoonFeature3Desc': 'Simple and secure checkout with Telebirr, CBE Birr or Cash on Delivery.',
      'backToHome': 'Back to Home',
      'exploreOtherServices': 'Explore Food & Courier Services',
      'document': 'Document',
      'electronics': 'Electronics',
      'anything': 'Anything',
      'parcelDelivery': 'Parcel Delivery',
      'parcelSubtitle': 'Items, boxes & packages',
      'foodDelivery': 'Food & Drinks',
      'foodSubtitle': 'Local restaurants & cafes',
      'documentDelivery': 'Documents',
      'documentSubtitle': 'Urgent papers & letters',
      'expressDelivery': 'Express Courier',
      'expressSubtitle': 'Direct priority drop-off',
      'specialPromo': 'SPECIAL PROMO',
      'saveOnOrders': 'Save on Orders',
      'promoSubtitle': 'Apply promo codes at checkout for instant discounts & free delivery!',
      'freeDelivery': 'FREE DELIVERY',
      'birrOff': 'ETB OFF',
      'percentOff': '% OFF',
      'liveOrder': 'Live Order',
      'expressCourier': 'Express Courier',
      'active247': 'Active 24/7',
      'tapToTrack': 'Tap to track',
      'instantPickup': 'Instant Pickup',
      'doorstepDropoff': 'Doorstep Dropoff',
      'searchFoodHint': 'Search food or restaurant...',
      'searchCategoryHint': 'Search',
      'searchResults': 'Search results',
      'clearFilters': 'Clear filters',
      'filterMenuByCategory': 'Filter Menu by Category',
      'reset': 'Reset',
      'popularFood': 'Popular food',
      'viewAll': 'View all',
      'noDishesMatching': 'No dishes matching',
      'noDishesAvailable': 'No dishes available right now.',
      'dish': 'dish',
      'dishes': 'dishes',
      'dishesSelected': 'selected',
      'partners': 'partners',
      'totalInclDelivery': 'total (incl. delivery)',
      'plusDeliveryFee': '+ delivery fee',
      'checkout': 'Checkout',
      'viewAndComplete': 'View & Complete',
      'active': 'Active',

      // Home Deliveries Card
      'createDelivery': 'Request Delivery',
      'activeDelivery': 'Active Delivery',
      'activeDeliveries': 'Active Deliveries',
      'activeDeliveriesSubtitle': 'Track live courier updates',
      'noActiveDeliveries': 'No active deliveries right now',
      'requestOneNow': 'Need to send something? Request your first delivery in seconds!',
      'trackOrder': 'Track Order',
      'viewOtp': 'View OTP',
      'thisWeek': 'This Week',
      'deliveriesCompleted': 'Deliveries Completed',
      'fastReliable': 'Fast & Reliable',
      'cityWideCoverage': 'City-wide coverage',
      'recentDeliveries': 'Recent Deliveries',
      'noPastDeliveries': 'No past deliveries yet',

      // Create Delivery Flow
      'step1Title': 'Service & Details',
      'step2Title': 'Pickup & Destination',
      'step3Title': 'Checkout & Payment',
      'chooseService': 'Choose service',
      'chooseServiceSub': 'Select what you need delivered',
      'fromPartners': 'From\nPartners',
      'fromPartnersSub': 'Food and\nshops',
      'orderAnything': 'Order\nAnything',
      'orderAnythingSub': 'Parcels and\nmore',
      'yourOrderSelection': 'Your order selection',
      'yourPartner': 'Your partner',
      'changePartner': 'Change partner',
      'selectPartnerRestaurant': 'Select Partner Restaurant',
      'tapToChoosePartner': 'Tap to choose partner in Bale Robe',
      'partnerSubtotal': 'Partner subtotal',
      'addAnotherPartner': 'Add another partner',
      'selectPickupLocation': 'Pickup location',
      'selectDestinationLocation': 'Destination location',
      'searchLocation': 'Search location',
      'useCurrentGps': 'Use Current GPS Location',
      'destinationRequired': 'Please enter the drop-off address, or tap My location.',
      'pickupLocation': 'Pickup Location',
      'destinationLocation': 'Destination Location',
      'itemCategory': 'Item Category',
      'itemDescription': 'Item Description',
      'describeItemHint': 'Describe the item or package to be delivered',
      'receiverName': 'Receiver Name',
      'receiverPhone': 'Receiver Phone',
      'specialInstructions': 'Special Instructions (Optional)',
      'specialInstructionsHint': 'e.g. Call upon arrival, gate code...',
      'submitRequest': 'Submit Delivery Request',
      'deliveryOtp': 'Delivery OTP',
      'otpInstruction': 'Provide this One-Time Password to your rider upon arrival to complete delivery.',
      'riderHasArrived': 'Rider Has Arrived!',
      'riderArrivedSub': 'Show this 6-digit code to complete the handoff safely.',

      // Payment & Checkout
      'paymentMethod': 'Payment Method',
      'uploadReceipt': 'Upload Payment Receipt',
      'receiptAttached': 'Receipt Attached',
      'deliveryFee': 'Delivery Fee',
      'subtotal': 'Subtotal',
      'totalPayment': 'Total Payment',
      'manualTransfer': 'Manual Transfer Instructions',
      'transferTargetAccount': 'Transfer Target Account:',
      'copiedToClipboard': 'copied to clipboard!',
      'accountHolderNameLabel': 'Name:',
      'copyAccountNumber': 'Copy account number',
      'accountNumber': 'Account number',
      'accountNumberCopied': 'Account number copied to clipboard!',
      'transferInstructionPrefix': 'Please send ',
      'transferInstructionTo': ' to ',
      'transferInstructionSuffix': ' and upload the transaction receipt below.',
      'help': 'Help',
      'paymentAssistanceTitle': 'Payment Assistance & Help',
      'paymentAssistanceDesc': 'If you encounter any issues sending payments or verifying your transaction slip, our support team is available 24/7:',
      'callSupportHotline': 'Call Support Hotline',
      'telegramSupportChannel': 'Telegram Support Channel',
      'closeHelp': 'Close Help',

      // Delivery Tracking & Details
      'customer': 'Customer',
      'phone': 'Phone',
      'pickup': 'Pickup',
      'destination': 'Destination',
      'item': 'Item',
      'instructions': 'Instructions',
      'cancellationReason': 'Cancellation Reason',
      'paymentAndReceipt': 'Payment & Receipt',
      'paymentMethodLabel': 'Method:',
      'viewUploadedSlip': 'View Uploaded Transfer Slip',
      'waitingForRiderAssignment': 'Waiting for Rider Assignment',
      'waitingRiderDesc': 'Your delivery is submitted and awaiting admin dispatch. Once a rider is assigned, live tracking and rider contact will become available.',
      'trackOrderStatus': 'Track Order Status',
      'assignedRider': 'Assigned Rider',
      'callRider': 'Call Rider',
      'cancelDeliveryRequest': 'Cancel Delivery Request',
      'cancelConfirmTitle': 'Cancel Delivery?',
      'cancelConfirmMsg': 'Are you sure you want to cancel this delivery request?',
      'keepDelivery': 'No, Keep It',
      'yesCancel': 'Yes, Cancel',
      'deliveryCancelled': 'Delivery request cancelled.',
      'cancelFailed': 'Failed to cancel delivery.',
      'showQrCode': 'Show QR Code',
      'showOtpCode': 'Show 4-Digit Code',
      'orderCompleted': 'Delivery Completed!',
      'orderCompletedDesc': 'Thank you for using Balera Delivery.',
      'done': 'Done',
      'orderPlaced': 'Order Placed',
      'riderAssigned': 'Rider Assigned',
      'pickedUp': 'Picked Up',
      'arrived': 'Arrived',

      // Notifications Screen
      'all': 'All',
      'unread': 'Unread',
      'system': 'System',
      'readAll': 'Read all',
      'noNotifications': 'No notifications yet',
      'clearAll': 'Clear All',
      'clearNotificationsTitle': 'Clear All Notifications?',
      'clearNotificationsMsg': 'Are you sure you want to delete all notifications?',

      // Profile & Settings
      'accountSettings': 'ACCOUNT SETTINGS',
      'editProfile': 'Edit Profile',
      'editProfileSub': 'Update your name, contact phone, and address',
      'changePassword': 'Change Password',
      'changePasswordSub': 'Manage and update your account security password',
      'notificationSettings': 'Notification Settings',
      'notificationSettingsSub': 'Configure order updates, rider arrival, and sound alerts',
      'languagePreference': 'Language Preference',
      'languagePreferenceSub': 'English, Afaan Oromoo, አማርኛ',
      'supportAndInfo': 'SUPPORT & INFORMATION',
      'helpSupport': 'Help & Customer Support',
      'helpSupportSub': 'Contact Balera dispatch hotline and FAQ assistance',
      'aboutUs': 'About Balera Delivery',
      'aboutUsSub': 'Learn about our services across Bale Robe and beyond',
      'privacyPolicy': 'Privacy Policy',
      'termsOfService': 'Terms of Service',
      'legal': 'LEGAL',
      'privacyPolicySub': 'How we collect, use and protect your data',
      'termsOfServiceSub': 'The rules for using Balera Delivery',
      'legalConsentPrefix': 'By creating an account, you agree to our',
      'legalConsentAnd': 'and',
      'copied': 'Copied',
      'saveChanges': 'Save Changes',
      'profileUpdated': 'Profile updated successfully!',
      'updateFailed': 'Failed to update profile',
      'fullNameRequired': 'Full name is required',
      'phoneReadOnly': 'Phone Number (Read-only)',
      'defaultAddress': 'Default Address (Optional)',
      'addressHint': 'e.g. Bale Robe, Kebele 01',
      'currentPassword': 'Current Password',
      'enterCurrentPassword': 'Enter your current password',
      'newPassword': 'New Password',
      'min6Chars': 'Minimum 6 characters',
      'confirmNewPassword': 'Confirm New Password',
      'updatePassword': 'Update Password',
      'passwordUpdated': 'Password updated successfully!',
      'deliveryStatusUpdates': 'Delivery Status Updates',
      'deliveryStatusUpdatesDesc': 'Real-time alerts when your order status changes (Picked up, On the way)',
      'riderArrivalAlerts': 'Rider Arrival Alerts',
      'riderArrivalAlertsDesc': 'Immediate alert and OTP reminder when rider arrives at your doorstep',
      'smsBackupNotifications': 'SMS Backup Notifications',
      'smsBackupDesc': 'Receive delivery updates and OTP via SMS if app is closed or offline',
      'alertSoundsVibration': 'Alert Sounds & Vibration',
      'alertSoundsDesc': 'Play distinctive audio tones for critical order arrival and OTP alerts',
      'discountsPromotions': 'Discounts & Promotions',
      'discountsPromotionsDesc': 'Exclusive restaurant coupons, holiday offers, and seasonal discounts',
      'contactSupport': 'Contact Balera Support',
      'faq': 'Frequently Asked Questions',
      'supportPhone': 'Support Phone',
      'supportEmail': 'Support Email',
      'headquarters': 'Headquarters',
      'baleRobeEthiopia': 'Bale Robe, Oromia, Ethiopia',

      // Controls
      'cancel': 'Cancel',
      'save': 'Save',
      'confirm': 'Confirm',
      'ok': 'OK',
      'continueText': 'Continue',
      'back': 'Back',
      'inProgress': 'In Progress',
      'completed': 'Completed',
      'cancelled': 'Cancelled',

      // Delivery Statuses
      'statusPending': 'Pending',
      'statusAssigned': 'Assigned',
      'statusAccepted': 'Accepted',
      'statusArrived': 'Arrived at Pickup',
      'statusPickedUp': 'Picked Up',
      'statusOnTheWay': 'On the Way',
      'statusDelivered': 'Delivered',
      'statusCompleted': 'Completed',
      'statusCancelled': 'Cancelled',

      // Flow & Verification Dialogs
      'requestSubmitted': 'Request Submitted!',
      'requestSubmittedSub': 'Your delivery request has been sent to our dispatch team.',
      'trackingCodeOrId': 'Tracking Code / Delivery ID',
      'waitingRiderAssignmentDesc': 'Please wait while the admin assigns an available rider. You can track assignment status or return home.',
      'trackDeliveryStatus': 'Track Delivery Status',
      'backToHome': 'Back to Home',
      'deliveryVerification': 'Delivery Verification',
      'qrCodePrimary': 'QR Code (Primary)',
      'otpCode': 'OTP Code',
      'qrScanInstruction': 'Show this QR code to the rider to scan and confirm package delivery.',
      'otpUseAlternative': 'Rider camera not working? Use OTP code instead',
      'otpTellRiderInstruction': 'Tell this 6-digit code to the rider after you have received your package.',
      'packageReceivedDone': 'Package Received - Done',
      'copyOtpCode': 'Copy OTP Code',
      'otpCopied': 'OTP copied to clipboard!',
      'otpLoading': 'Loading your code…',
      'gpsUnavailable': 'We couldn\'t get your location. Please move near a window or type the address.',
      'cameraUnavailable': 'The camera isn\'t available. Opening your gallery instead…',
      'galleryUnavailable': 'Couldn\'t open the photo. Please try again or choose another image.',
      'otpNotReady': 'Your code is still loading. Please wait a moment.',
      'trackingCodeCopied': 'Tracking code copied to clipboard!',
      'inspectionWarning': 'Do not verify before physically receiving and inspecting your package.',
      'priceBreakdown': 'Price Breakdown & POS Invoice',
      'serviceAndPackingFee': 'Service & Packing Fee',
      'totalPayableAmount': 'Total Payable Amount',
      'feeAtCheckout': 'At checkout',
      'foodSubtotal': 'Food subtotal',
      'calculatingPrice': 'Calculating your price…',
      'priceLoadFailed': 'We couldn\'t calculate your price. Check your connection and try again.',
      'tryAgain': 'Try again',
      'extraStopsNote': 'Includes {count} extra pickup stop(s) × ETB {fee}',
      'promoCodeLabel': 'Promo code',
      'promoCodeHint': 'Enter promo code',
      'applyPromo': 'Apply',
      'promoApplied': 'Promo applied',
      'discountLabel': 'Discount',
      'waitForPrice': 'Please wait until your price is calculated.',
      'paymentReceiptSlip': 'Payment Receipt Slip *',
      'attachReceiptHint': 'Attach screenshot or camera photo of your transfer receipt',
      'camera': 'Camera',
      'gallery': 'Gallery',
      'noReceiptYet': 'No receipt attached yet',
      'inspectZoom': 'Inspect / Zoom',
      'remove': 'Remove',
      'okGotIt': 'OK, Got It',
      'vehicle': 'Vehicle',
      'trackRider': 'Track Rider',
      'completedAt': 'Completed at',
      'viewDetails': 'View Details',
      'refreshStatus': 'Refresh Status',
      'fullscreenLiveMap': 'Fullscreen Live Map',
      'viewFullDeliveryDetails': 'View Full Delivery Details',
      'copyTrackingCode': 'Copy Tracking Code',
      'trackPackage': 'Track Package',
      'waitingForRiderToVerifyOtp': 'Waiting for Rider to Verify OTP',
      'waitingRiderOtpPrompt': 'You cannot complete the delivery yet. Please share your 6-digit OTP code below with the rider. The rider must enter and confirm it in their app to finish the delivery.',
      'checkAgain': 'Check Again',
      'dismiss': 'Dismiss',
    },

    // =========================================================================
    // AFAAN OROMOO
    // =========================================================================
    'om': {
      // General / Brand
      'appName': 'Balera Delivery',
      'tagline': 'Ergaa Saffisaa, Amanamaa fi Nageenya Qabu',
      'selectLanguage': 'Afaan Filadhaa',
      'chooseLanguageDesc': 'Afaan ittiin fayyadamuu barbaaddan filadhaa',
      'language': 'Afaan',
      'english': 'English',
      'afaanOromo': 'Afaan Oromoo',
      'amharic': 'አማርኛ',
      'sloganEn': 'From Bale, Delivered Smart.',
      'sloganOm': 'Baale Irraa, Sirnaan Geessina.',

      // Navigation Tabs
      'home': 'Fuula Duraa',
      'orders': 'Ajajoota',
      'deliveries': 'Ergaawwan',
      'myDeliveries': 'Ergaawwan Koo',
      'alerts': 'Beeksisa',
      'notifications': 'Beeksisa',
      'account': 'Herrega',
      'profile': 'Profaayilii',
      'settingsAndProfile': 'Qindaa\'ina & Profaayilii',

      // Greetings
      'goodMorning': 'Baga nagaan bultan,',
      'goodAfternoon': 'Baga nagaan ooltan,',
      'goodEvening': 'Baga nagaan dhiitan,',

      // Auth
      'welcomeBack': 'Baga nagaan dhuftan',
      'loginSubtitle': 'Gara herrega keessaniitti seenuuf seenaa',
      'createAccount': 'Herrega Uumaa',
      'registerSubtitle': 'Jalqabuuf odeeffannoo keessan guutaa',
      'fullName': 'Maqaa Guutuu',
      'enterFullName': 'Maqaa guutuu galchaa',
      'phoneNumber': 'Lakkoofsa Bilbilaa',
      'enterPhoneNumber': 'Lakkoofsa bilbilaa galchaa',
      'password': 'Jecha Darbii',
      'enterPassword': 'Jecha darbii galchaa',
      'confirmPassword': 'Jecha Darbii Mirkaneessi',
      'forgotPassword': 'Jecha darbii irraanfattanii?',
      'login': 'Seenaa',
      'register': 'Galmaa\'aa',
      'alreadyHaveAccount': 'Herrega duraan qabduu?',
      'dontHaveAccount': 'Herrega hin qabduu?',
      'logout': 'Ba\'aa',
      'logoutSubtitle': 'Nageenyaan herrega keessan keessaa ba\'aa',
      'deleteAccount': 'Herrega haqi',
      'deleteAccountTitle': 'Herrega keessan dhaabbataan haquu',
      'deleteAccountIntro': 'Kun deebi\'ee hin sirraa\'u. Herrega keessan keessaa ni baatu, herrega kanaan deebitanii seenuu hin dandeessan. Booda lakkoofsa bilbilaa kanaan herrega haaraa uumuu ni dandeessu.',
      'deleteAccountRemovedTitle': 'Waan nuti haqnu',
      'deleteAccountRemovedBody': 'Maqaa, lakkoofsa bilbilaa, imeelii, teessoo, beeksisa keessan, akkasumas maqaa, bilbila fi teessoo namoota fudhatanii ajaja keessan duraanii keessa jiran.',
      'deleteAccountKeptTitle': 'Waan nuti kuufnu',
      'deleteAccountKeptBody': 'Galmee ajajaa fi kaffaltii maqaa hin qabne (gatii, nyaata, nagahee) kan herregaa fi kaffaltii mootorotaaf kuufuu qabnu. Kunneen maqaa ykn bilbila keessan wajjin hin walqabatan.',
      'deleteAccountPasswordLabel': 'Mirkaneessuuf jecha icciitii galchaa',
      'deleteAccountPasswordRequired': 'Maaloo jecha icciitii keessan galchaa.',
      'deleteAccountButton': 'Herrega koo haqi',
      'deleteAccountConfirmTitle': 'Herrega haquu?',
      'deleteAccountConfirmMessage': 'Herregni fi odeeffannoon dhuunfaa keessan dhaabbataan ni haqama. Kun deebi\'ee hin sirraa\'u.',
      'deleteAccountDone': 'Herregni keessan haqameera.',
      'logoutConfirmTitle': 'Balera keessaa ba\'uu barbaadduu?',
      'logoutConfirmMessage': 'Herrega keessan keessaa ba\'uu keessan mirkaneeffattuu?',
      'verifiedCustomer': 'Maamila Mirkanaa\'e',
      'resetPassword': 'Jecha Darbii Haaromsi',
      'requestSent': 'Gaaffiin Ergameera',
      'backToSignIn': 'Gara Seensatti Deebi\'i',
      'forgotYourPassword': 'Jecha darbii irraanfattanii?',
      'forgotPasswordPrompt': 'Lakk. bilbilaa keessan galchuun herrega keessan deebisaa argadhaa.',

      // Splash / Onboarding
      'splashTitle1': 'Ergaa Saffisaa fi Qaxalee',
      'splashDesc1': 'Baalee guutuutti ergaa keessan saffisaan, amanamaa fi nageenyaan ergaa fi fudhadhaa.',
      'splashTitle2': 'Hordoffii Kallattii',
      'splashDesc2': 'Nama ergaa geessu bakka fudhatamaa irraa kaasee hanga balbala keessaniitti maappii irratti hordofaa.',
      'splashTitle3': 'Walharkaa Fuudhinsa OTP',
      'splashDesc3': 'Geessituu wajjin kallattiin walqunnamuu fi koodii OTP\'n nageenya guutuun walharkaa fuudhaa.',
      'skip': 'Darbii',
      'getStarted': 'Jalqabaa',
      'next': 'Itti Aanu',

      // Home Services & Hero
      'services': 'Tajaajiloota',
      'ourServices': 'Tajaajiloota Keenya',
      'servicesSubtitle': 'Fudhatama saffisaa fi tajaajila ergaa Baalee Roobee',
      'food': 'Nyaata',
      'parcel': 'Paarkazii',
      'ecommerce': 'Daldala',
      'comingSoon': 'Dhiyootti Eegala',
      'ecommerceComingSoonTitle': 'Gabaan Toora Interneetii Dhiyootti Eegala',
      'ecommerceComingSoonDesc': 'Bittaa toora interneetii fi tajaajila ergaa saffisaa balbala keessaniitti fiduuf suuqilee amanamoo Baalee Roobee waliin qophiirra jirra.',
      'comingSoonFeature1Title': 'Suuqilee Baalee Roobee',
      'comingSoonFeature1Desc': 'Uffata, meeshaalee barnootaa, faaya fi meeshaalee jireenyaa suuqilee naannoorraa bitadhaa.',
      'comingSoonFeature2Title': 'Ergaa Saffisaa Guyyaa Tokkoo',
      'comingSoonFeature2Desc': 'Meeshaalee bitattanii daqiiqaa muraasa keessatti hordoffii GPS waliin balbala keessanitti argadhaa.',
      'comingSoonFeature3Title': 'Kaffaltii Salphaa fi Amanamaa',
      'comingSoonFeature3Desc': 'Telebirr, CBE Birr yookiin yeroo meeshaan isin qaqqabu kaffaltii raawwadhaa.',
      'backToHome': 'Gara Fuula Jalqabaatti',
      'exploreOtherServices': 'Tajaajila Nyaataa & Ergaa Ilaalaa',
      'document': 'Sanada',
      'electronics': 'Elektirooniksii',
      'anything': 'Waan Hunda',
      'parcelDelivery': 'Ergaa Paarkazii',
      'parcelSubtitle': 'Meeshaalee, saanduqa fi paakeejii',
      'foodDelivery': 'Nyaata & Dhugaatii',
      'foodSubtitle': 'Maniin nyaataa fi kaaffee naannoo',
      'documentDelivery': 'Sanadoota',
      'documentSubtitle': 'Waraqaalee fi xalayaalee ariifachiisoo',
      'expressDelivery': 'Ergaa Saffisaa',
      'expressSubtitle': 'Kallattiin dursa kennuun geessuu',
      'specialPromo': 'BEEKSISA ADDAA',
      'saveOnOrders': 'Baasii Hir\'isi',
      'promoSubtitle': 'Koodii beeksisaa galchuun hir\'ifama saffisaa fi ergaa bilisaa argadhaa!',
      'freeDelivery': 'ERGAA BILISAA',
      'birrOff': 'HIR\'IFAMA ETB',
      'percentOff': 'HIR\'IFAMA %',
      'liveOrder': 'Ajaja Kallattii',
      'expressCourier': 'Ergaa Saffisaa',
      'active247': 'Tajaajila 24/7',
      'tapToTrack': 'Hordofuuf tuqaa',
      'instantPickup': 'Fudhatama Saffisaa',
      'doorstepDropoff': 'Balbala Dura Geessuu',
      'searchFoodHint': 'Nyaata ykn mana nyaataa barbaadaa...',
      'searchCategoryHint': 'Barbaadi',
      'searchResults': 'Bu\'aa barbaachaa',
      'clearFilters': 'Gingilchaa haaqi',
      'filterMenuByCategory': 'Tarree nyaataa gosaan calali',
      'reset': 'Haaromsi',
      'popularFood': 'Nyaata Jaallatamaa',
      'viewAll': 'Hunda Ilaali',
      'noDishesMatching': 'Nyaanni walsimu hin jiru',
      'noDishesAvailable': 'Ammaaf nyaanni qophaa\'e hin jiru.',
      'dish': 'nyaata',
      'dishes': 'nyaatawwan',
      'dishesSelected': 'filatame',
      'partners': 'michuuwwan',
      'totalInclDelivery': 'waliigala (ergaa dabalatee)',
      'plusDeliveryFee': '+ kaffaltii ergaa',
      'checkout': 'Kaffalaa',
      'viewAndComplete': 'Ilaalaa & Xumuraa',
      'active': 'Hojii Irra',

      // Home Deliveries Card
      'createDelivery': 'Ergaa Gaafadhaa',
      'activeDelivery': 'Ergaa Ammaa',
      'activeDeliveries': 'Ergaawwan Ammaa',
      'activeDeliveriesSubtitle': 'Odeeffannoo kallattii hordofaa',
      'noActiveDeliveries': 'Yeroo ammaa ergaan hojjetamaa jiru hin jiru',
      'requestOneNow': 'Meeshaa erguu barbaadduu? Sekondoota muraasa keessatti gaafadhaa!',
      'trackOrder': 'Hordofaa',
      'viewOtp': 'OTP Ilaali',
      'thisWeek': 'Torbee Kana',
      'deliveriesCompleted': 'Ergaawwan Xumuraman',
      'fastReliable': 'Saffisaa fi Amanamaa',
      'cityWideCoverage': 'Magaalaa guutuu keessatti',
      'recentDeliveries': 'Ergaawwan Dhiyoo',
      'noPastDeliveries': 'Ergaan darbe hin jiru',

      // Create Delivery Flow
      'step1Title': 'Tajaajila & Odeeffannoo',
      'step2Title': 'Bakka Fudhatamaa & Geessituu',
      'step3Title': 'Kaffaltii & Xumura',
      'chooseService': 'Tajaajila filadhaa',
      'chooseServiceSub': 'Wanta ergamu filadhaa',
      'fromPartners': 'Michuuwwan\nIrraa',
      'fromPartnersSub': 'Nyaata fi\nsuuqota',
      'orderAnything': 'Waan Hunda\nAjajaa',
      'orderAnythingSub': 'Paarkazii fi\nkan biroo',
      'yourOrderSelection': 'Filannoo ajaja keessanii',
      'yourPartner': 'Michuu keessan',
      'changePartner': 'Michuu jijjiiraa',
      'selectPartnerRestaurant': 'Manni Nyaataa Michuu Filadhaa',
      'tapToChoosePartner': 'Bale Roobeetti michuu filachuuf tuqaa',
      'partnerSubtotal': 'Dimshaasha michuu',
      'addAnotherPartner': 'Michuu biraa dabali',
      'selectPickupLocation': 'Bakka fudhatamaa',
      'selectDestinationLocation': 'Bakka geessituu',
      'searchLocation': 'Bakka barbaadaa',
      'useCurrentGps': 'Bakka GPS Ammaa Fayyadami',
      'destinationRequired': 'Bakka geessituu galchuun dirqama!',
      'pickupLocation': 'Bakka Fudhatamaa',
      'destinationLocation': 'Bakka Geessituu',
      'itemCategory': 'Gosa Meeshaa',
      'itemDescription': 'Ibsa Meeshaa',
      'describeItemHint': 'Meeshaa ergamu ibsaa',
      'receiverName': 'Maqaa Fudhataa',
      'receiverPhone': 'Bilbila Fudhataa',
      'specialInstructions': 'Qajeelfama Addaa (Filannoo)',
      'specialInstructionsHint': 'fkn. Yeroo geessan bilbilaa, koodii balbalaa...',
      'submitRequest': 'Ergaa Gaafadhaa',
      'deliveryOtp': 'OTP Ergaa',
      'otpInstruction': 'Ergaa xumuruuf yeroo inni ga\'u koodii kana namicha ergaa geessuuf kennaa.',
      'riderHasArrived': 'Geessituun Ga\'eera!',
      'riderArrivedSub': 'Nageenyaan walharkaa fuudhuuf koodii lakkoofsa 6 kana agarsiisaa.',

      // Payment & Checkout
      'paymentMethod': 'Mala Kaffaltii',
      'uploadReceipt': 'Ragaa Kaffaltii Olkaayaa',
      'receiptAttached': 'Ragaan Qabateera',
      'deliveryFee': 'Kaffaltii Ergaa',
      'subtotal': 'Waliigala Duraa',
      'totalPayment': 'Kaffaltii Waliigalaa',
      'manualTransfer': 'Qajeelfama Kaffaltii Harkaatiin',
      'transferTargetAccount': 'Herrega Kaffaltiin Itti Dhangala\'u:',
      'copiedToClipboard': 'gara gabateetti waraabameera!',
      'accountHolderNameLabel': 'Maqaa:',
      'copyAccountNumber': 'Lakkoofsa herregaa waraabi',
      'accountNumber': 'Lakkoofsa herregaa',
      'accountNumberCopied': 'Lakkoofsi herregaa garagalfameera!',
      'transferInstructionPrefix': 'Mee ',
      'transferInstructionTo': ' gara ',
      'transferInstructionSuffix': ' tti dabarsaa, sana booda nagahee kaffaltichaa armaan gaditti olkaa\'aa.',
      'help': 'Gargaarsa',
      'paymentAssistanceTitle': 'Gargaarsa & Deeggarsa Kaffaltii',
      'paymentAssistanceDesc': 'Yoo kaffaltii erguu ykn nagahee mirkaneessuu irratti rakkoon isin mudate, gareen deeggarsa keenya yeroo hunda qophiidha:',
      'callSupportHotline': 'Sarara Deeggarsaa Bilbilaa',
      'telegramSupportChannel': 'Chaanalii Telegiraamii Deeggarsaa',
      'closeHelp': 'Gargaarsa Cufi',

      // Delivery Tracking & Details
      'customer': 'Maamila',
      'phone': 'Bilbila',
      'pickup': 'Bakka Fudhatamaa',
      'destination': 'Bakka Geessituu',
      'item': 'Meeshaa',
      'instructions': 'Qajeelfama',
      'cancellationReason': 'Sababa Haqameef',
      'paymentAndReceipt': 'Kaffaltii & Nagahee',
      'paymentMethodLabel': 'Mala:',
      'viewUploadedSlip': 'Nagahee Kaffaltii Ilaali',
      'waitingForRiderAssignment': 'Ramaddii Geessituu Eegaa Jira',
      'waitingRiderDesc': 'Ergaan keessan ergamee jira. Yeroo geessituun ramadamu hordoffii kallattii fi qunnamtiin ni banama.',
      'trackOrderStatus': 'Haala Ajajaa Hordofaa',
      'assignedRider': 'Geessituu Ramadame',
      'callRider': 'Geessituutti Bilbilaa',
      'cancelDeliveryRequest': 'Ergaa Kana Haqaa',
      'cancelConfirmTitle': 'Ergaa haquu barbaadduu?',
      'cancelConfirmMsg': 'Ergaa kana haquu keessan mirkaneeffattuu?',
      'keepDelivery': 'Lakki, Haata\'u',
      'yesCancel': 'Eeyyee, Haaqi',
      'deliveryCancelled': 'Ergaan haqameera.',
      'cancelFailed': 'Ergaa haquun hin danda\'amne.',
      'showQrCode': 'Koodii QR Agarsiisaa',
      'showOtpCode': 'Koodii Lakkoofsa 4 Agarsiisaa',
      'orderCompleted': 'Ergaan Xumurameera!',
      'orderCompletedDesc': 'Balera Delivery fayyadamuu keessaniif galatoomaa.',
      'done': 'Xumurameera',
      'orderPlaced': 'Ajajni Galmeeffameera',
      'riderAssigned': 'Geessituun Ramadameera',
      'pickedUp': 'Fudhatameera',
      'arrived': 'Ga\'eera',

      // Notifications Screen
      'all': 'Hunda',
      'unread': 'Kan hin dubbifamne',
      'system': 'Sirna',
      'readAll': 'Hunda dubbisi',
      'noNotifications': 'Ammaaf beeksisni hin jiru',
      'clearAll': 'Hunda Haaqi',
      'clearNotificationsTitle': 'Beeksisa hunda haquu barbaadduu?',
      'clearNotificationsMsg': 'Beeksisa hundumaa haquu keessan mirkaneeffattuu?',

      // Profile & Settings
      'accountSettings': 'QINDAA\'INA HERREGA',
      'editProfile': 'Profaayilii Gulaali',
      'editProfileSub': 'Maqaa, bilbila fi teessoo keessan fooyyessaa',
      'changePassword': 'Jecha Darbii Jijjiiri',
      'changePasswordSub': 'Nageenya herrega keessaniif jecha darbii jijjiiraa',
      'notificationSettings': 'Qindaa\'ina Beeksisaa',
      'notificationSettingsSub': 'Odeeffannoo ajajaa fi sagalee beeksisaa qindeeffadhaa',
      'languagePreference': 'Filannoo Afaanii',
      'languagePreferenceSub': 'English, Afaan Oromoo, አማርኛ',
      'supportAndInfo': 'DEEGGARSA & ODEEFFANNOO',
      'helpSupport': 'Gargaarsa & Deeggarsa Maamilaa',
      'helpSupportSub': 'Lakk. bilbilaa fi gargaarsa Balera argadhaa',
      'aboutUs': 'Waa\'ee Balera Delivery',
      'aboutUsSub': 'Tajaajila keenya Baalee Roobee fi naannoo ishee baruuf',
      'privacyPolicy': 'Imaammata Dhuunfaa',
      'termsOfService': 'Waliigaltee Tajaajilaa',
      'legal': 'SEERA',
      'privacyPolicySub': 'Odeeffannoo keessan akkamitti walitti qabnu, fayyadamnu fi eegnu',
      'termsOfServiceSub': 'Seera Balera Delivery itti fayyadamuu',
      'legalConsentPrefix': 'Herrega uumuun, kanneen armaan gadii ni fudhattu:',
      'legalConsentAnd': 'fi',
      'copied': 'Garagalfameera',
      'saveChanges': 'Jijjiirama Olkaawi',
      'profileUpdated': 'Profaayiliin milkaa\'inaan fooyya\'eera!',
      'updateFailed': 'Profaayilii fooyyessuun hin danda\'amne',
      'fullNameRequired': 'Maqaa guutuu galchuun dirqama',
      'phoneReadOnly': 'Lakkoofsa Bilbilaa (Dubbisa qofa)',
      'defaultAddress': 'Teessoo Durtii (Filannoo)',
      'addressHint': 'fkn. Baalee Roobee, Ganda 01',
      'currentPassword': 'Jecha Darbii Ammaa',
      'enterCurrentPassword': 'Jecha darbii ammaa galchaa',
      'newPassword': 'Jecha Darbii Haaraa',
      'min6Chars': 'Yoo xiqqaate arfiilee 6',
      'confirmNewPassword': 'Jecha Darbii Haaraa Mirkaneessi',
      'updatePassword': 'Jecha Darbii Jijjiiri',
      'passwordUpdated': 'Jechi darbii milkaa\'inaan jijjiirameera!',
      'deliveryStatusUpdates': 'Haala Ergaa Yeroo Yeroon',
      'deliveryStatusUpdatesDesc': 'Yeroo haalli ajaja keessanii jijjiiramu beeksisa saffisaa',
      'riderArrivalAlerts': 'Beeksisa Ga\'iinsa Geessituu',
      'riderArrivalAlertsDesc': 'Yeroo geessituun ga\'u beeksisa fi yaadachiisa OTP',
      'smsBackupNotifications': 'Beeksisa Ergaa Gabaabaa (SMS)',
      'smsBackupDesc': 'Yeroo intarneetiin hin jirre ergaa gabaabaan argadhaa',
      'alertSoundsVibration': 'Sagalee & Raafama Beeksisaa',
      'alertSoundsDesc': 'Beeksisa barbaachisaadhaaf sagalee dhageessisi',
      'discountsPromotions': 'Hir\'ifama & Beeksisa',
      'discountsPromotionsDesc': 'Kennaawwan addaa fi hir\'ifama yeroo',
      'contactSupport': 'Deeggarsa Balera Qunnamaa',
      'faq': 'Gaaffilee Yeroo Baay\'ee Gaafataman',
      'supportPhone': 'Bilbila Deeggarsaa',
      'supportEmail': 'Imeelii Deeggarsaa',
      'headquarters': 'Waajjira Muummee',
      'baleRobeEthiopia': 'Baalee Roobee, Oromiyaa, Itoophiyaa',

      // Controls
      'cancel': 'Dhiisi',
      'save': 'Olkaawi',
      'confirm': 'Mirkaneessi',
      'ok': 'TOLE',
      'continueText': 'Itti Fufi',
      'back': 'Duubatti',
      'inProgress': 'Hojjetamaa jira',
      'completed': 'Xumurame',
      'cancelled': 'Haqame',

      // Delivery Statuses
      'statusPending': 'Eegamaa jira',
      'statusAssigned': 'Ramadameera',
      'statusAccepted': 'Fudhatameera',
      'statusArrived': 'Bakka fudhatamaa ga\'eera',
      'statusPickedUp': 'Fudhatameera',
      'statusOnTheWay': 'Karaarra jira',
      'statusDelivered': 'Geessifameera',
      'statusCompleted': 'Xumurameera',
      'statusCancelled': 'Haqameera',

      // Flow & Verification Dialogs
      'requestSubmitted': 'Gaaffiin Ergameera!',
      'requestSubmittedSub': 'Gaaffiin ergaa keessanii gara qindeessitoota keenyaatti ergameera.',
      'trackingCodeOrId': 'Koodii Hordoffii / ID Ergaa',
      'waitingRiderAssignmentDesc': 'Mootorri bilisa ta\'e hamma ramadamutti mee eegaa. Haala ramaddii hordofuu yookiin fuula duraatti deebi\'uu dandeessu.',
      'trackDeliveryStatus': 'Haala Ergaa Hordofaa',
      'backToHome': 'Fuula Duraatti Deebi\'i',
      'deliveryVerification': 'Mirkaneessa Ergaa',
      'qrCodePrimary': 'Koodii QR (Dursa)',
      'otpCode': 'Koodii OTP',
      'qrScanInstruction': 'Ergaan gahuu isaa mirkaneessuuf koodii QR kana mootoraaf agarsiisaa.',
      'otpUseAlternative': 'Kaameraan mootoraa hin hojjennee? Koodii OTP fayyadamaa',
      'otpTellRiderInstruction': 'Ergaa keessan erga fudhattanii booda koodii lakkoofsa 6 qabu kana mootoraaf himaa.',
      'packageReceivedDone': 'Ergaan Fudhatameera - Xumurame',
      'copyOtpCode': 'Koodii OTP Waraabi',
      'otpCopied': 'Koodiin OTP garagalfameera!',
      'otpLoading': 'Koodiin keessan fe\'amaa jira…',
      'gpsUnavailable': 'Bakka keessan argachuu hin dandeenye. Gara foddaa dhiyaadhaa ykn teessoo barreessaa.',
      'cameraUnavailable': 'Kaameraan hin argamu. Galmee suuraa banaa jirra…',
      'galleryUnavailable': 'Suuraa banuu hin dandeenye. Irra deebi\'aa yaalaa ykn suuraa biraa filadhaa.',
      'otpNotReady': 'Koodiin keessan ammallee fe\'amaa jira. Xiqqoo eegaa.',
      'trackingCodeCopied': 'Koodiin hordoffii garagalfameera!',
      'inspectionWarning': 'Ergaa keessan harkaan fudhattanii osoo hin sakatta\'in dura hin mirkaneessinaa.',
      'priceBreakdown': 'Tarree Kafaltii & Nagahee POS',
      'serviceAndPackingFee': 'Kaffaltii Tajaajilaa & Saamsuu',
      'totalPayableAmount': 'Ida\'ama Kaffalamu Guutuu',
      'feeAtCheckout': 'Kaffaltii irratti',
      'foodSubtotal': 'Gatii nyaataa',
      'calculatingPrice': 'Gatiin keessan herregamaa jira…',
      'priceLoadFailed': 'Gatii keessan herreguu hin dandeenye. Interneetii keessan mirkaneeffadhaatii irra deebi\'aa yaalaa.',
      'tryAgain': 'Irra deebi\'ii yaali',
      'extraStopsNote': 'Bakka fudhannaa dabalataa {count} × ETB {fee} of keessaa qaba',
      'promoCodeLabel': 'Koodii hir\'ifamaa',
      'promoCodeHint': 'Koodii hir\'ifamaa galchi',
      'applyPromo': 'Fayyadami',
      'promoApplied': 'Hir\'ifamni hojii irra oole',
      'discountLabel': 'Hir\'ifama',
      'waitForPrice': 'Hanga gatiin keessan herregamutti xiqqoo eegaa.',
      'paymentReceiptSlip': 'Nagahee Kaffaltii *',
      'attachReceiptHint': 'Suuraa nagahee dabarsaa baankii ykn moobaayilaa dhiyeessaa',
      'camera': 'Kaameraa',
      'gallery': 'Gaalerii',
      'noReceiptYet': 'Nagaheen kaffaltii hin qabsiifamne',
      'inspectZoom': 'Ilaali / Guddisi',
      'remove': 'Haqi',
      'okGotIt': 'Tole, Hubadheera',
      'vehicle': 'Konkolaataa/Mootora',
      'trackRider': 'Mootora Hordofaa',
      'completedAt': 'Yeroo xumurame',
      'viewDetails': 'Bal\'ina Ilaali',
      'refreshStatus': 'Haala Haaromsi',
      'fullscreenLiveMap': 'Kaartaa Guutuu',
      'viewFullDeliveryDetails': 'Bal\'ina Ergaa Guutuu',
      'copyTrackingCode': 'Koodii Hordoffii Waraabi',
      'trackPackage': 'Ergaa Hordofaa',
      'waitingForRiderToVerifyOtp': 'Mootorri OTP Mirkaneessuuf Eegamaa Jira',
      'waitingRiderOtpPrompt': 'Ergaa kana xumuruu hin dandeessan. Koodii OTP keessan mootoraaf kennaa. Mootorichi appii isaa irratti galchee xumuruu qaba.',
      'checkAgain': 'Ammas Ilaali',
      'dismiss': 'Dhiisi',
    },

    // =========================================================================
    // AMHARIC (አማርኛ)
    // =========================================================================
    'am': {
      // General / Brand
      'appName': 'ባሌራ ዴሊቨሪ',
      'tagline': 'ፈጣን፣ አስተማማኝ እና ደህንነቱ የተጠበቀ ማድረሻ',
      'selectLanguage': 'ቋንቋ ይምረጡ',
      'chooseLanguageDesc': 'ለመተግበሪያው የሚመርጡትን ቋንቋ ይምረጡ',
      'language': 'ቋንቋ',
      'english': 'English',
      'afaanOromo': 'Afaan Oromoo',
      'amharic': 'አማርኛ',
      'sloganEn': 'From Bale, Delivered Smart.',
      'sloganOm': 'Baale Irraa, Sirnaan Geessina.',

      // Navigation Tabs
      'home': 'መነሻ',
      'orders': 'ትዕዛዞች',
      'deliveries': 'ማድረሻዎች',
      'myDeliveries': 'የእኔ ማድረሻዎች',
      'alerts': 'ማሳወቂያዎች',
      'notifications': 'ማሳወቂያዎች',
      'account': 'መለያ',
      'profile': 'መገለጫ',
      'settingsAndProfile': 'ቅንብሮች እና መገለጫ',

      // Greetings
      'goodMorning': 'እንደምን አደሩ፣',
      'goodAfternoon': 'እንደምን ዋሉ፣',
      'goodEvening': 'እንደምን አመሹ፣',

      // Auth
      'welcomeBack': 'እንኳን ደህና መጡ',
      'loginSubtitle': 'ወደ መለያዎ ለመግባት ይግቡ',
      'createAccount': 'መለያ ይፍጠሩ',
      'registerSubtitle': 'ለመጀመር ዝርዝር መረጃዎን ይሙሉ',
      'fullName': 'ሙሉ ስም',
      'enterFullName': 'ሙሉ ስምዎን ያስገቡ',
      'phoneNumber': 'ስልክ ቁጥር',
      'enterPhoneNumber': 'ስልክ ቁጥርዎን ያስገቡ',
      'password': 'የይለፍ ቃል',
      'enterPassword': 'የይለፍ ቃልዎን ያስገቡ',
      'confirmPassword': 'የይለፍ ቃል ያረጋግጡ',
      'forgotPassword': 'የይለፍ ቃል ረሱ?',
      'login': 'ይግቡ',
      'register': 'ይመዝገቡ',
      'alreadyHaveAccount': 'መለያ አለዎት?',
      'dontHaveAccount': 'መለያ የለዎትም?',
      'logout': 'ይውጡ',
      'logoutSubtitle': 'ከዚህ መሳሪያ ደህንነቱ በተጠበቀ ሁኔታ ይውጡ',
      'deleteAccount': 'መለያ ሰርዝ',
      'deleteAccountTitle': 'መለያዎን በቋሚነት ይሰርዙ',
      'deleteAccountIntro': 'ይህ ሊቀለበስ አይችልም። ከመለያዎ ይወጣሉ፣ በዚህ መለያ እንደገና መግባት አይችሉም። በኋላ በተመሳሳይ ስልክ ቁጥር አዲስ መለያ መፍጠር ይችላሉ።',
      'deleteAccountRemovedTitle': 'የምንሰርዘው',
      'deleteAccountRemovedBody': 'ስምዎን፣ ስልክ ቁጥርዎን፣ ኢሜይልዎን፣ አድራሻዎን፣ ማሳወቂያዎችዎን እና በቀደሙት ትዕዛዞችዎ ውስጥ ያሉ የተቀባዮች ስሞች፣ ስልኮች እና አድራሻዎች።',
      'deleteAccountKeptTitle': 'የምናስቀምጠው',
      'deleteAccountKeptBody': 'ለሂሳብ እና ለሹፌሮች ክፍያ ማስቀመጥ ያለብን ማንነትን የማይገልጹ የትዕዛዝ እና የክፍያ መዝገቦች (መጠን፣ ምግቦች፣ ደረሰኞች)። ከስምዎ ወይም ከስልክዎ ጋር አይያያዙም።',
      'deleteAccountPasswordLabel': 'ለማረጋገጥ የይለፍ ቃልዎን ያስገቡ',
      'deleteAccountPasswordRequired': 'እባክዎ የይለፍ ቃልዎን ያስገቡ።',
      'deleteAccountButton': 'መለያዬን ሰርዝ',
      'deleteAccountConfirmTitle': 'መለያ ይሰረዝ?',
      'deleteAccountConfirmMessage': 'መለያዎ እና የግል መረጃዎ በቋሚነት ይሰረዛሉ። ይህ ሊቀለበስ አይችልም።',
      'deleteAccountDone': 'መለያዎ ተሰርዟል።',
      'logoutConfirmTitle': 'ከባሌራ መውጣት ይፈልጋሉ?',
      'logoutConfirmMessage': 'እርግጠኛ ነዎት ከመለያዎ መውጣት ይፈልጋሉ?',
      'verifiedCustomer': 'የተረጋገጠ ደንበኛ',
      'resetPassword': 'የይለፍ ቃል ይቀይሩ',
      'requestSent': 'ጥያቄዎ ተልኳል',
      'backToSignIn': 'ወደ መግቢያ ተመለስ',
      'forgotYourPassword': 'የይለፍ ቃልዎን ረሱት?',
      'forgotPasswordPrompt': 'ስልክ ቁጥርዎን በማስገባት የመለያዎን የይለፍ ቃል መልሰው ያግኙ።',

      // Splash / Onboarding
      'splashTitle1': 'ፈጣን እና ዘመናዊ ማድረሻ',
      'splashDesc1': 'በባሌ እና አካባቢው እቃዎችን በፍጥነት፣ በአስተማማኝ ሁኔታ እና በሙሉ እርጋታ ይላኩ እና ይቀበሉ።',
      'splashTitle2': 'የቀጥታ ክትትል',
      'splashDesc2': 'የተመደበውን ሹፌር እቃውን ካነሳበት ጊዜ ጀምሮ ደጃፍዎ እስኪደርስ ድረስ በቀጥታ ካርታ ላይ ይከታተሉ።',
      'splashTitle3': 'ደህንነቱ የተጠበቀ የOTP ርክክብ',
      'splashDesc3': 'ከሹፌሩ ጋር ቀጥታ ግንኙነት እና ፈጣን የOTP ማረጋገጫ ለ100% አስተማማኝ እና የተረጋገጠ ርክክብ።',
      'skip': 'ዝለል',
      'getStarted': 'ይጀምሩ',
      'next': 'ቀጣይ',

      // Home Services & Hero
      'services': 'አገልግሎቶች',
      'ourServices': 'አገልግሎቶቻችን',
      'servicesSubtitle': 'ፈጣን ማንሳት እና የፖስታ አገልግሎት በባሌ ሮቤ',
      'food': 'ምግብ',
      'parcel': 'የእቃ ማድረሻ',
      'ecommerce': 'የኢኮሜርስ',
      'comingSoon': 'በቅርቡ ይጠብቁ',
      'ecommerceComingSoonTitle': 'የኢኮሜርስ ገበያ በቅርቡ ይመጣል',
      'ecommerceComingSoonDesc': 'የመስመር ላይ ግብይትን እና ፈጣን የቀን ማድረሻ አገልግሎትን በባሌ ሮቤ ከሚገኙ ሱቆች ጋር በመሆን ይዘንላችሁ ልንቀርብ በዝግጅት ላይ ነን።',
      'comingSoonFeature1Title': 'የባሌ ሮቤ መደብሮች',
      'comingSoonFeature1Desc': 'አልባሳትን፣ የትምህርት መገልገያዎችን፣ መዋቢያዎችን እና የዕለት ተዕለት እቃዎችን ከአካባቢዎ ሱቆች በቀጥታ ይዘዙ።',
      'comingSoonFeature2Title': 'ፈጣን የቀን ማድረሻ',
      'comingSoonFeature2Desc': 'ያዘዙትን እቃ በደቂቃዎች ውስጥ በቀጥታ የጂፒኤስ ክትትል እስከ ደጃፍዎ ድረስ እናደርሳለን።',
      'comingSoonFeature3Title': 'ቀላል እና አስተማማኝ ክፍያ',
      'comingSoonFeature3Desc': 'በቴሌብር፣ በሲቢኢ ብር ወይም እቃው ሲደርስዎ በቀላሉ ይክፈሉ።',
      'backToHome': 'ወደ መነሻ ገጽ ተመለስ',
      'exploreOtherServices': 'የምግብ እና የፖስታ አገልግሎቶችን ይመልከቱ',
      'document': 'ሰነዶች',
      'electronics': 'ኤሌክትሮኒክስ',
      'anything': 'ማንኛውም እቃ',
      'parcelDelivery': 'የእቃ ማድረሻ',
      'parcelSubtitle': 'እቃዎች፣ ጥቅሎች እና ሳጥኖች',
      'foodDelivery': 'ምግብና መጠጦች',
      'foodSubtitle': 'የአካባቢው ሬስቶራንቶች እና ካፌዎች',
      'documentDelivery': 'ሰነዶች',
      'documentSubtitle': 'አስቸኳይ ወረቀቶችና ደብዳቤዎች',
      'expressDelivery': 'ፈጣን ፖስታ',
      'expressSubtitle': 'ቀጥታ ቅድሚያ የሚሰጠው ማድረሻ',
      'specialPromo': 'ልዩ ቅናሽ',
      'saveOnOrders': 'በቅናሽ እዘዙ',
      'promoSubtitle': 'በቼክአውት ወቅት የፕሮሞ ኮድ በመጠቀም ቅናሾችን እና ነፃ ማድረሻዎችን ያግኙ!',
      'freeDelivery': 'ነፃ ማድረሻ',
      'birrOff': 'ETB ቅናሽ',
      'percentOff': '% ቅናሽ',
      'liveOrder': 'የቀጥታ ትዕዛዝ',
      'expressCourier': 'ፈጣን ፖስታ',
      'active247': 'የ24/7 አገልግሎት',
      'tapToTrack': 'ለመከታተል ይንኩ',
      'instantPickup': 'ፈጣን ማንሳት',
      'doorstepDropoff': 'ደጃፍዎ ድረስ ማድረስ',
      'searchFoodHint': 'ምግብ ወይም ሬስቶራንት ይፈልጉ...',
      'searchCategoryHint': 'ይፈልጉ',
      'searchResults': 'የፍለጋ ውጤቶች',
      'clearFilters': 'ማጣሪያዎችን አጽዳ',
      'filterMenuByCategory': 'የምግብ ዝርዝር በዓይነት ይምረጡ',
      'reset': 'ዳግም አስጀምር',
      'popularFood': 'ተወዳጅ ምግቦች',
      'viewAll': 'ሁሉንም ይመልከቱ',
      'noDishesMatching': 'የሚዛመድ ምግብ አልተገኘም',
      'noDishesAvailable': 'በአሁኑ ሰዓት ምንም የተዘጋጀ ምግብ የለም።',
      'dish': 'ምግብ',
      'dishes': 'ምግቦች',
      'dishesSelected': 'ተመርጧል',
      'partners': 'አጋሮች',
      'totalInclDelivery': 'ጠቅላላ (ከማድረሻ ጋር)',
      'plusDeliveryFee': '+ የማድረሻ ክፍያ',
      'checkout': 'ክፍያ ፈጽሙ',
      'viewAndComplete': 'ይመልከቱ እና ያጠናቁ',
      'active': 'በሂደት ላይ',

      // Home Deliveries Card
      'createDelivery': 'ማድረሻ ይጠይቁ',
      'activeDelivery': 'አሁን ያለ ማድረሻ',
      'activeDeliveries': 'አሁን ያሉ ማድረሻዎች',
      'activeDeliveriesSubtitle': 'የቀጥታ ሁኔታን ይከታተሉ',
      'noActiveDeliveries': 'በአሁኑ ሰዓት ምንም ንቁ ማድረሻ የለም',
      'requestOneNow': 'የሚላክ እቃ አለዎት? በሰከንዶች ውስጥ የመጀመሪያ ማድረሻዎን ይጠይቁ!',
      'trackOrder': 'ትዕዛዝ ይከታተሉ',
      'viewOtp': 'OTP ይመልከቱ',
      'thisWeek': 'በዚህ ሳምንት',
      'deliveriesCompleted': 'የተጠናቀቁ ማድረሻዎች',
      'fastReliable': 'ፈጣን እና አስተማማኝ',
      'cityWideCoverage': 'መላውን ከተማ ያካተተ',
      'recentDeliveries': 'የቅርብ ጊዜ ማድረሻዎች',
      'noPastDeliveries': 'እስካሁን ምንም ያለፉ ማድረሻዎች የሉም',

      // Create Delivery Flow
      'step1Title': 'አገልግሎት እና ዝርዝሮች',
      'step2Title': 'የመነሻ እና መድረሻ ቦታ',
      'step3Title': 'ክፍያ እና ማጠቃለያ',
      'chooseService': 'አገልግሎት ይምረጡ',
      'chooseServiceSub': 'የሚላከውን እቃ ይምረጡ',
      'fromPartners': 'ከአጋሮቻችን',
      'fromPartnersSub': 'ምግብ እና\nሱቆች',
      'orderAnything': 'ማንኛውንም\nእዘዙ',
      'orderAnythingSub': 'ጥቅሎች እና\nሌሎች',
      'yourOrderSelection': 'የትዕዛዝዎ ምርጫ',
      'yourPartner': 'የእርስዎ አጋር',
      'changePartner': 'አጋር ቀይር',
      'selectPartnerRestaurant': 'አጋር ሆቴል/ሬስቶራንት ይምረጡ',
      'tapToChoosePartner': 'በባሌ ሮቤ አጋር ለመምረጥ ይንኩ',
      'partnerSubtotal': 'የአጋር ንዑስ ድምር',
      'addAnotherPartner': 'ሌላ አጋር ጨምር',
      'selectPickupLocation': 'የመነሻ ቦታ',
      'selectDestinationLocation': 'የመድረሻ ቦታ',
      'searchLocation': 'ቦታ ይፈልጉ',
      'useCurrentGps': 'የአሁኑን የGPS ቦታ ተጠቀም',
      'destinationRequired': 'የመድረሻ ቦታ ማስገባት ግዴታ ነው!',
      'pickupLocation': 'የመነሻ ቦታ',
      'destinationLocation': 'የመድረሻ ቦታ',
      'itemCategory': 'የእቃው ዓይነት',
      'itemDescription': 'የእቃው ዝርዝር',
      'describeItemHint': 'የሚላከውን እቃ ወይም ጥቅል ይግለጹ',
      'receiverName': 'የተቀባይ ስም',
      'receiverPhone': 'የተቀባይ ስልክ',
      'specialInstructions': 'ልዩ መመሪያ (አማራጭ)',
      'specialInstructionsHint': 'ምሳሌ፡ ሲደርሱ ይደውሉ፣ የበር ቁጥር...',
      'submitRequest': 'የማድረሻ ጥያቄውን ላክ',
      'deliveryOtp': 'የማድረሻ OTP',
      'otpInstruction': 'ማድረሻውን ለማጠናቀቅ ሹፌሩ ሲደርስ ይህን OTP ይስጡት።',
      'riderHasArrived': 'ሹፌሩ ደርሷል!',
      'riderArrivedSub': 'ርክክቡን በደህና ለማጠናቀቅ ይህን ባለ 6 አሃዝ ኮድ ያሳዩ።',

      // Payment & Checkout
      'paymentMethod': 'የክፍያ ዘዴ',
      'uploadReceipt': 'የክፍያ ደረሰኝ ያያይዙ',
      'receiptAttached': 'ደረሰኝ ተያይዟል',
      'deliveryFee': 'የማድረሻ ክፍያ',
      'subtotal': 'ንዑስ ድምር',
      'totalPayment': 'ጠቅላላ ክፍያ',
      'manualTransfer': 'የባንክ ማስተላለፊያ መመሪያ',
      'transferTargetAccount': 'ገንዘብ የሚላክበት የባንክ ሂሳብ፡',
      'copiedToClipboard': 'ተቀድቷል!',
      'accountHolderNameLabel': 'ስም፡',
      'copyAccountNumber': 'የሂሳብ ቁጥር ቅዳ',
      'accountNumber': 'የሂሳብ ቁጥር',
      'accountNumberCopied': 'የሂሳብ ቁጥሩ ተቀድቷል!',
      'transferInstructionPrefix': 'እባክዎ ',
      'transferInstructionTo': ' ወደ ',
      'transferInstructionSuffix': ' ያስተላልፉ እና የግብይት ደረሰኙን ከታች ያያይዙ።',
      'help': 'እርዳታ',
      'paymentAssistanceTitle': 'የክፍያ ድጋፍ እና እርዳታ',
      'paymentAssistanceDesc': 'ክፍያዎችን ሲልኩ ወይም የግብይት ደረሰኝዎን ሲያረጋግጡ ችግር ካጋጠመዎት የድጋፍ ቡድናችን ሁልጊዜ ዝግጁ ነው፡',
      'callSupportHotline': 'የድጋፍ መስመር ይደውሉ',
      'telegramSupportChannel': 'የቴሌግራም ድጋፍ ቻናል',
      'closeHelp': 'እርዳታን ዝጋ',

      // Delivery Tracking & Details
      'customer': 'ደንበኛ',
      'phone': 'ስልክ',
      'pickup': 'የመነሻ ቦታ',
      'destination': 'የመድረሻ ቦታ',
      'item': 'የእቃው ዓይነት',
      'instructions': 'መመሪያ',
      'cancellationReason': 'የተሰረዘበት ምክንያት',
      'paymentAndReceipt': 'ክፍያ እና ደረሰኝ',
      'paymentMethodLabel': 'ዘዴ፡',
      'viewUploadedSlip': 'የተላከውን የክፍያ ደረሰኝ ይመልከቱ',
      'waitingForRiderAssignment': 'የሹፌር ምደባ በመጠባበቅ ላይ',
      'waitingRiderDesc': 'ትዕዛዝዎ ገብቷል፣ የሹፌር ምደባ በመጠባበቅ ላይ ነው። ሹፌር እንደተመደበ የቀጥታ ክትትል እና ስልክ ይከፈታል።',
      'trackOrderStatus': 'የትዕዛዝ ሁኔታን ይከታተሉ',
      'assignedRider': 'የተመደበ ሹፌር',
      'callRider': 'ለሹፌሩ ይደውሉ',
      'cancelDeliveryRequest': 'የማድረሻ ጥያቄውን ይሰርዙ',
      'cancelConfirmTitle': 'ማድረሻውን መሰረዝ ይፈልጋሉ?',
      'cancelConfirmMsg': 'እርግጠኛ ነዎት ይህን የማድረሻ ጥያቄ መሰረዝ ይፈልጋሉ?',
      'keepDelivery': 'አይ፣ ይቆይ',
      'yesCancel': 'አዎ፣ ሰርዝ',
      'deliveryCancelled': 'የማድረሻ ጥያቄው ተሰርዟል።',
      'cancelFailed': 'ማድረሻውን መሰረዝ አልተሳካም።',
      'showQrCode': 'የQR ኮድ አሳይ',
      'showOtpCode': 'ባለ 4 አሃዝ ኮድ አሳይ',
      'orderCompleted': 'ማድረሻው ተጠናቋል!',
      'orderCompletedDesc': 'ባሌራ ዴሊቨሪን ስለተጠቀሙ እናመሰግናለን።',
      'done': 'ተጠናቋል',
      'orderPlaced': 'ትዕዛዝ ገብቷል',
      'riderAssigned': 'ሹፌር ተመድቧል',
      'pickedUp': 'ተነስቷል',
      'arrived': 'ደርሷል',

      // Notifications Screen
      'all': 'ሁሉም',
      'unread': 'ያልተነበበ',
      'system': 'የሲስተም',
      'readAll': 'ሁሉንም አንብብ',
      'noNotifications': 'እስካሁን ምንም ማሳወቂያዎች የሉም',
      'clearAll': 'ሁሉንም አጽዳ',
      'clearNotificationsTitle': 'ሁሉንም ማሳወቂያዎች ማጽዳት ይፈልጋሉ?',
      'clearNotificationsMsg': 'እርግጠኛ ነዎት ሁሉንም ማሳወቂያዎች መሰረዝ ይፈልጋሉ?',

      // Profile & Settings
      'accountSettings': 'የመለያ ቅንብሮች',
      'editProfile': 'መገለጫ ያርትዑ',
      'editProfileSub': 'ስምዎን፣ ስልክዎን እና አድራሻዎን ያሻሽሉ',
      'changePassword': 'የይለፍ ቃል ይቀይሩ',
      'changePasswordSub': 'የመለያዎን የይለፍ ቃል ያስተዳድሩ እና ይቀይሩ',
      'notificationSettings': 'የማሳወቂያ ቅንብሮች',
      'notificationSettingsSub': 'የትዕዛዝ ሁኔታዎችን እና የማሳወቂያ ድምጾችን ያዘጋጁ',
      'languagePreference': 'የቋንቋ ምርጫ',
      'languagePreferenceSub': 'English, Afaan Oromoo, አማርኛ',
      'supportAndInfo': 'ድጋፍ እና መረጃ',
      'helpSupport': 'እርዳታ እና የደንበኞች ድጋፍ',
      'helpSupportSub': 'የባሌራ የደንበኞች አገልግሎት እና ተደጋጋሚ ጥያቄዎች',
      'aboutUs': 'ስለ ባሌራ ዴሊቨሪ',
      'aboutUsSub': 'በባሌ ሮቤ እና አካባቢው ስላሉ አገልግሎቶቻችን ይወቁ',
      'privacyPolicy': 'የግላዊነት ፖሊሲ',
      'termsOfService': 'የአገልግሎት ውሎች',
      'legal': 'ሕጋዊ',
      'privacyPolicySub': 'መረጃዎን እንዴት እንደምንሰበስብ፣ እንደምንጠቀም እና እንደምንጠብቅ',
      'termsOfServiceSub': 'ባሌራ ዴሊቨሪን የመጠቀሚያ ደንቦች',
      'legalConsentPrefix': 'መለያ በመፍጠር በሚከተሉት ይስማማሉ፡',
      'legalConsentAnd': 'እና',
      'copied': 'ተቀድቷል',
      'saveChanges': 'ለውጦችን አስቀምጥ',
      'profileUpdated': 'መገለጫዎ በተሳካ ሁኔታ ተሻሽሏል!',
      'updateFailed': 'መገለጫውን ማሻሻል አልተሳካም',
      'fullNameRequired': 'ሙሉ ስም ማስገባት ግዴታ ነው',
      'phoneReadOnly': 'ስልክ ቁጥር (የማይቀየር)',
      'defaultAddress': 'መደበኛ አድራሻ (አማራጭ)',
      'addressHint': 'ምሳሌ፡ ባሌ ሮቤ፣ ቀበሌ 01',
      'currentPassword': 'የአሁኑ የይለፍ ቃል',
      'enterCurrentPassword': 'የአሁኑን የይለፍ ቃል ያስገቡ',
      'newPassword': 'አዲስ የይለፍ ቃል',
      'min6Chars': 'ቢያንስ 6 ቁምፊዎች',
      'confirmNewPassword': 'አዲሱን የይለፍ ቃል ያረጋግጡ',
      'updatePassword': 'የይለፍ ቃል ቀይር',
      'passwordUpdated': 'የይለፍ ቃል በተሳካ ሁኔታ ተቀይሯል!',
      'deliveryStatusUpdates': 'የትዕዛዝ ሁኔታ ማሳወቂያዎች',
      'deliveryStatusUpdatesDesc': 'የትዕዛዝዎ ሁኔታ ሲቀየር የቀጥታ ማሳወቂያዎች',
      'riderArrivalAlerts': 'የሹፌር መድረስ ማሳወቂያ',
      'riderArrivalAlertsDesc': 'ሹፌሩ ሲደርስ ፈጣን ማሳወቂያ እና የOTP ማስታወሻ',
      'smsBackupNotifications': 'የSMS አጭር መልዕክት ማሳወቂያ',
      'smsBackupDesc': 'ኢንተርኔት በማይኖርበት ጊዜ በSMS መልዕክት ይቀበሉ',
      'alertSoundsVibration': 'የማሳወቂያ ድምጽ እና ንዝረት',
      'alertSoundsDesc': 'ለአስፈላጊ ማሳወቂያዎች ድምጽ አሰማ',
      'discountsPromotions': 'ቅናሾች እና ማስታወቂያዎች',
      'discountsPromotionsDesc': 'ልዩ ቅናሾች እና ወቅታዊ ማስታወቂያዎች',
      'contactSupport': 'የባሌራ ድጋፍ ሰጪዎችን ያግኙ',
      'faq': 'ተደጋግመው የሚጠየቁ ጥያቄዎች',
      'supportPhone': 'የድጋፍ ስልክ',
      'supportEmail': 'የድጋፍ ኢሜይል',
      'headquarters': 'ዋና መሥሪያ ቤት',
      'baleRobeEthiopia': 'ባሌ ሮቤ፣ ኦሮሚያ፣ ኢትዮጵያ',

      // Controls
      'cancel': 'ይቅር',
      'save': 'አስቀምጥ',
      'confirm': 'አረጋግጥ',
      'ok': 'እሺ',
      'continueText': 'ይቀጥሉ',
      'back': 'ተመለስ',
      'inProgress': 'በሂደት ላይ',
      'completed': 'የተጠናቀቀ',
      'cancelled': 'የተሰረዘ',

      // Delivery Statuses
      'statusPending': 'በመጠባበቅ ላይ',
      'statusAssigned': 'ተመድቧል',
      'statusAccepted': 'ተቀባይነት አግኝቷል',
      'statusArrived': 'መነሻ ቦታ ደርሷል',
      'statusPickedUp': 'ተነስቷል',
      'statusOnTheWay': 'በመንገድ ላይ ነው',
      'statusDelivered': 'ደርሷል',
      'statusCompleted': 'ተጠናቋል',
      'statusCancelled': 'ተሰርዟል',

      // Flow & Verification Dialogs
      'requestSubmitted': 'ጥያቄዎ ገብቷል!',
      'requestSubmittedSub': 'የማድረሻ ጥያቄዎ ወደ አከፋፋይ ቡድናችን ተልኳል።',
      'trackingCodeOrId': 'የክትትል ኮድ / የማድረሻ መታወቂያ',
      'waitingRiderAssignmentDesc': 'እባክዎ ሹፌር እስኪመደብ ይጠብቁ። የምደባውን ሁኔታ መከታተል ወይም ወደ ዋናው ገጽ መመለስ ይችላሉ።',
      'trackDeliveryStatus': 'የማድረሻ ሁኔታን ይከታተሉ',
      'backToHome': 'ወደ ዋና ገጽ ተመለስ',
      'deliveryVerification': 'የማድረሻ ማረጋገጫ',
      'qrCodePrimary': 'QR ኮድ (ዋና)',
      'otpCode': 'የOTP ኮድ',
      'qrScanInstruction': 'እቃው መድረሱን ለማረጋገጥ ይህንን የQR ኮድ ለሹፌሩ ያሳዩ።',
      'otpUseAlternative': 'የሹፌሩ ካሜራ አልሰራም? በምትኩ የOTP ኮድ ይጠቀሙ',
      'otpTellRiderInstruction': 'እቃዎን ከተቀበሉ በኋላ ይህንን ባለ 6 አሃዝ ኮድ ለሹፌሩ ይንገሩ።',
      'packageReceivedDone': 'እቃው ተረክቧል - ተጠናቋል',
      'copyOtpCode': 'የOTP ኮድ ቅዳ',
      'otpCopied': 'የOTP ኮድ ተቀድቷል!',
      'otpLoading': 'ኮድዎ በመጫን ላይ ነው…',
      'gpsUnavailable': 'አካባቢዎን ማግኘት አልቻልንም። እባክዎ ወደ መስኮት ይጠጉ ወይም አድራሻውን ይጻፉ።',
      'cameraUnavailable': 'ካሜራው አይገኝም። በምትኩ የፎቶ ማዕከልዎን እየከፈትን ነው…',
      'galleryUnavailable': 'ፎቶውን መክፈት አልተቻለም። እባክዎ እንደገና ይሞክሩ ወይም ሌላ ምስል ይምረጡ።',
      'otpNotReady': 'ኮድዎ ገና በመጫን ላይ ነው። እባክዎ ትንሽ ይጠብቁ።',
      'trackingCodeCopied': 'የክትትል ኮዱ ተቀድቷል!',
      'inspectionWarning': 'እቃዎን በአካል ተቀብለው እስካልመረመሩ ድረስ አያረጋግጡ።',
      'priceBreakdown': 'የዋጋ ዝርዝር እና የክፍያ ደረሰኝ',
      'serviceAndPackingFee': 'የአገልግሎት እና የማሸጊያ ክፍያ',
      'totalPayableAmount': 'አጠቃላይ የሚከፈል ድምር',
      'feeAtCheckout': 'በክፍያ ጊዜ',
      'foodSubtotal': 'የምግብ ድምር',
      'calculatingPrice': 'ዋጋዎ እየተሰላ ነው…',
      'priceLoadFailed': 'ዋጋዎን ማስላት አልቻልንም። ግንኙነትዎን አረጋግጠው እንደገና ይሞክሩ።',
      'tryAgain': 'እንደገና ሞክር',
      'extraStopsNote': '{count} ተጨማሪ የመውሰጃ ቦታ(ዎች) × ETB {fee} ያካትታል',
      'promoCodeLabel': 'የቅናሽ ኮድ',
      'promoCodeHint': 'የቅናሽ ኮድ ያስገቡ',
      'applyPromo': 'ተግብር',
      'promoApplied': 'ቅናሹ ተተግብሯል',
      'discountLabel': 'ቅናሽ',
      'waitForPrice': 'እባክዎ ዋጋዎ እስኪሰላ ድረስ ይጠብቁ።',
      'paymentReceiptSlip': 'የክፍያ ደረሰኝ *',
      'attachReceiptHint': 'የባንክ ወይም የሞባይል ክፍያ ደረሰኝ ፎቶ እዚህ ያያይዙ',
      'camera': 'ካሜራ',
      'gallery': 'ጋለሪ',
      'noReceiptYet': 'እስካሁን ምንም ደረሰኝ አልተያያዘም',
      'inspectZoom': 'ተመልከት / አጉላ',
      'remove': 'አስወግድ',
      'okGotIt': 'እሺ፣ ገብቶኛል',
      'vehicle': 'ተሽከርካሪ/ሞተር',
      'trackRider': 'ሹፌሩን ይከታተሉ',
      'completedAt': 'የተጠናቀቀበት ሰዓት',
      'viewDetails': 'ዝርዝሩን ይመልከቱ',
      'refreshStatus': 'ሁኔታውን አድስ',
      'fullscreenLiveMap': 'ሙሉ ካርታ',
      'viewFullDeliveryDetails': 'ሙሉ የማድረሻ ዝርዝሮችን ይመልከቱ',
      'copyTrackingCode': 'የክትትል ኮዱን ቅዳ',
      'trackPackage': 'እቃውን ይከታተሉ',
      'waitingForRiderToVerifyOtp': 'ሹፌሩ የOTP ኮድ እስኪያረጋግጥ በመጠባበቅ ላይ',
      'waitingRiderOtpPrompt': 'እቃውን ገና ማጠናቀቅ አይቻልም። እባክዎ ባለ 6 አሃዝ የOTP ኮድዎን ለሹፌሩ ያጋሩ። ሹፌሩ በመተግበሪያው ላይ አስገብቶ ማረጋገጥ አለበት።',
      'checkAgain': 'እንደገና አረጋግጥ',
      'dismiss': 'ይቅር',
    },
  };

  String translate(String key) {
    final langCode = locale.languageCode;
    return _localizedValues[langCode]?[key] ??
        moreLocalizedValues[langCode]?[key] ??
        _localizedValues['en']?[key] ??
        moreLocalizedValues['en']?[key] ??
        key;
  }

  String t(String key) => translate(key);

  // Status Formatter helper
  String formatDeliveryStatus(String? rawStatus) {
    if (rawStatus == null || rawStatus.isEmpty) return t('statusPending');
    final upper = rawStatus.toUpperCase().replaceAll('-', '_');
    switch (upper) {
      case 'PENDING':
        return t('statusPending');
      case 'ASSIGNED':
        return t('statusAssigned');
      case 'ACCEPTED':
        return t('statusAccepted');
      case 'ARRIVED_AT_PICKUP':
      case 'ARRIVED':
        return t('statusArrived');
      case 'PICKED_UP':
        return t('statusPickedUp');
      case 'ON_THE_WAY':
        return t('statusOnTheWay');
      case 'DELIVERED':
        return t('statusDelivered');
      case 'COMPLETED':
        return t('statusCompleted');
      case 'CANCELLED':
      case 'CANCELED':
        return t('statusCancelled');
      default:
        return rawStatus;
    }
  }

  // Getters for convenience
  String get appName => t('appName');
  String get tagline => t('tagline');
  String get selectLanguage => t('selectLanguage');
  String get chooseLanguageDesc => t('chooseLanguageDesc');
  String get language => t('language');
  String get english => t('english');
  String get afaanOromo => t('afaanOromo');
  String get amharic => t('amharic');

  String get home => t('home');
  String get orders => t('orders');
  String get deliveries => t('deliveries');
  String get myDeliveries => t('myDeliveries');
  String get alerts => t('alerts');
  String get notifications => t('notifications');
  String get account => t('account');
  String get profile => t('profile');
  String get settingsAndProfile => t('settingsAndProfile');

  String get goodMorning => t('goodMorning');
  String get goodAfternoon => t('goodAfternoon');
  String get goodEvening => t('goodEvening');

  String get welcomeBack => t('welcomeBack');
  String get loginSubtitle => t('loginSubtitle');
  String get createAccount => t('createAccount');
  String get registerSubtitle => t('registerSubtitle');
  String get fullName => t('fullName');
  String get enterFullName => t('enterFullName');
  String get phoneNumber => t('phoneNumber');
  String get enterPhoneNumber => t('enterPhoneNumber');
  String get password => t('password');
  String get enterPassword => t('enterPassword');
  String get confirmPassword => t('confirmPassword');
  String get forgotPassword => t('forgotPassword');
  String get login => t('login');
  String get register => t('register');
  String get alreadyHaveAccount => t('alreadyHaveAccount');
  String get dontHaveAccount => t('dontHaveAccount');
  String get logout => t('logout');
  String get logoutSubtitle => t('logoutSubtitle');
  String get logoutConfirmTitle => t('logoutConfirmTitle');
  String get logoutConfirmMessage => t('logoutConfirmMessage');
  String get verifiedCustomer => t('verifiedCustomer');

  String get services => t('services');
  String get ourServices => t('ourServices');
  String get servicesSubtitle => t('servicesSubtitle');
  String get parcelDelivery => t('parcelDelivery');
  String get parcelSubtitle => t('parcelSubtitle');
  String get foodDelivery => t('foodDelivery');
  String get foodSubtitle => t('foodSubtitle');
  String get documentDelivery => t('documentDelivery');
  String get documentSubtitle => t('documentSubtitle');
  String get expressDelivery => t('expressDelivery');
  String get expressSubtitle => t('expressSubtitle');
  String get specialPromo => t('specialPromo');
  String get saveOnOrders => t('saveOnOrders');
  String get promoSubtitle => t('promoSubtitle');
  String get popularFood => t('popularFood');

  String get createDelivery => t('createDelivery');
  String get activeDelivery => t('activeDelivery');
  String get activeDeliveries => t('activeDeliveries');
  String get activeDeliveriesSubtitle => t('activeDeliveriesSubtitle');
  String get noActiveDeliveries => t('noActiveDeliveries');
  String get requestOneNow => t('requestOneNow');
  String get trackOrder => t('trackOrder');
  String get viewOtp => t('viewOtp');
  String get thisWeek => t('thisWeek');
  String get deliveriesCompleted => t('deliveriesCompleted');
  String get fastReliable => t('fastReliable');
  String get cityWideCoverage => t('cityWideCoverage');
  String get recentDeliveries => t('recentDeliveries');
  String get viewAll => t('viewAll');
  String get noPastDeliveries => t('noPastDeliveries');

  String get pickupLocation => t('pickupLocation');
  String get destinationLocation => t('destinationLocation');
  String get itemCategory => t('itemCategory');
  String get itemDescription => t('itemDescription');
  String get receiverName => t('receiverName');
  String get receiverPhone => t('receiverPhone');
  String get specialInstructions => t('specialInstructions');
  String get submitRequest => t('submitRequest');
  String get deliveryOtp => t('deliveryOtp');
  String get otpInstruction => t('otpInstruction');
  String get riderHasArrived => t('riderHasArrived');
  String get riderArrivedSub => t('riderArrivedSub');

  String get accountSettings => t('accountSettings');
  String get editProfile => t('editProfile');
  String get editProfileSub => t('editProfileSub');
  String get changePassword => t('changePassword');
  String get changePasswordSub => t('changePasswordSub');
  String get notificationSettings => t('notificationSettings');
  String get notificationSettingsSub => t('notificationSettingsSub');
  String get languagePreference => t('languagePreference');
  String get languagePreferenceSub => t('languagePreferenceSub');
  String get supportAndInfo => t('supportAndInfo');
  String get helpSupport => t('helpSupport');
  String get helpSupportSub => t('helpSupportSub');
  String get aboutUs => t('aboutUs');
  String get aboutUsSub => t('aboutUsSub');
  String get privacyPolicy => t('privacyPolicy');
  String get termsOfService => t('termsOfService');

  String get cancel => t('cancel');
  String get save => t('save');
  String get confirm => t('confirm');
  String get ok => t('ok');
  String get continueText => t('continueText');
  String get back => t('back');
  String get all => t('all');
  String get inProgress => t('inProgress');
  String get completed => t('completed');
  String get cancelled => t('cancelled');
  String get clearAll => t('clearAll');
  String get clearNotificationsTitle => t('clearNotificationsTitle');
  String get clearNotificationsMsg => t('clearNotificationsMsg');
  String get noNotifications => t('noNotifications');

  String get requestSubmitted => t('requestSubmitted');
  String get requestSubmittedSub => t('requestSubmittedSub');
  String get trackingCodeOrId => t('trackingCodeOrId');
  String get waitingRiderAssignmentDesc => t('waitingRiderAssignmentDesc');
  String get trackDeliveryStatus => t('trackDeliveryStatus');
  String get backToHome => t('backToHome');

  String get deliveryVerification => t('deliveryVerification');
  String get qrCodePrimary => t('qrCodePrimary');
  String get otpCode => t('otpCode');
  String get packageReceivedDone => t('packageReceivedDone');
  String get copyOtpCode => t('copyOtpCode');
  String get otpCopied => t('otpCopied');
  String get trackingCodeCopied => t('trackingCodeCopied');
  String get inspectionWarning => t('inspectionWarning');

  String get priceBreakdown => t('priceBreakdown');
  String get serviceAndPackingFee => t('serviceAndPackingFee');
  String get totalPayableAmount => t('totalPayableAmount');
  String get paymentReceiptSlip => t('paymentReceiptSlip');
  String get attachReceiptHint => t('attachReceiptHint');
  String get camera => t('camera');
  String get gallery => t('gallery');
  String get noReceiptYet => t('noReceiptYet');
  String get inspectZoom => t('inspectZoom');
  String get remove => t('remove');
  String get okGotIt => t('okGotIt');

  String get vehicle => t('vehicle');
  String get trackRider => t('trackRider');
  String get completedAt => t('completedAt');
  String get viewDetails => t('viewDetails');
  String get refreshStatus => t('refreshStatus');
  String get fullscreenLiveMap => t('fullscreenLiveMap');
  String get viewFullDeliveryDetails => t('viewFullDeliveryDetails');
  String get copyTrackingCode => t('copyTrackingCode');
  String get trackPackage => t('trackPackage');
  String get waitingForRiderToVerifyOtp => t('waitingForRiderToVerifyOtp');
  String get waitingRiderOtpPrompt => t('waitingRiderOtpPrompt');
  String get checkAgain => t('checkAgain');
  String get dismiss => t('dismiss');

  String get chooseService => t('chooseService');
  String get chooseServiceSub => t('chooseServiceSub');
  String get fromPartners => t('fromPartners');
  String get fromPartnersSub => t('fromPartnersSub');
  String get orderAnything => t('orderAnything');
  String get orderAnythingSub => t('orderAnythingSub');
  String get yourOrderSelection => t('yourOrderSelection');
  String get yourPartner => t('yourPartner');
  String get changePartner => t('changePartner');
  String get selectPartnerRestaurant => t('selectPartnerRestaurant');
  String get tapToChoosePartner => t('tapToChoosePartner');
  String get partnerSubtotal => t('partnerSubtotal');
  String get manualTransfer => t('manualTransfer');
  String get transferTargetAccount => t('transferTargetAccount');
  String get copiedToClipboard => t('copiedToClipboard');
  String get accountHolderNameLabel => t('accountHolderNameLabel');
  String get copyAccountNumber => t('copyAccountNumber');
  String get accountNumber => t('accountNumber');
  String get accountNumberCopied => t('accountNumberCopied');
  String get transferInstructionPrefix => t('transferInstructionPrefix');
  String get transferInstructionTo => t('transferInstructionTo');
  String get transferInstructionSuffix => t('transferInstructionSuffix');
  String get help => t('help');
  String get paymentAssistanceTitle => t('paymentAssistanceTitle');
  String get paymentAssistanceDesc => t('paymentAssistanceDesc');
  String get callSupportHotline => t('callSupportHotline');
  String get telegramSupportChannel => t('telegramSupportChannel');
  String get closeHelp => t('closeHelp');
  String get describeItemHint => t('describeItemHint');
  String get subtotal => t('subtotal');
  String get deliveryFee => t('deliveryFee');
  String get totalPayment => t('totalPayment');
  String get paymentMethod => t('paymentMethod');
  String get paymentMethodLabel => t('paymentMethodLabel');
  String get orderCompleted => t('orderCompleted');
  String get orderCompletedDesc => t('orderCompletedDesc');
  String get done => t('done');
  String get showQrCode => t('showQrCode');
  String get showOtpCode => t('showOtpCode');
  String get assignedRider => t('assignedRider');
  String get callRider => t('callRider');
  String get cancelDeliveryRequest => t('cancelDeliveryRequest');
  String get cancelConfirmTitle => t('cancelConfirmTitle');
  String get cancelConfirmMsg => t('cancelConfirmMsg');
  String get keepDelivery => t('keepDelivery');
  String get yesCancel => t('yesCancel');
  String get deliveryCancelled => t('deliveryCancelled');
  String get cancelFailed => t('cancelFailed');
  String get waitingForRiderAssignment => t('waitingForRiderAssignment');
  String get waitingRiderDesc => t('waitingRiderDesc');
  String get statusPending => t('statusPending');
  String get statusAssigned => t('statusAssigned');
  String get statusAccepted => t('statusAccepted');
  String get statusArrived => t('statusArrived');
  String get statusPickedUp => t('statusPickedUp');
  String get statusOnTheWay => t('statusOnTheWay');
  String get statusDelivered => t('statusDelivered');
  String get statusCompleted => t('statusCompleted');
  String get statusCancelled => t('statusCancelled');
  String get orderPlaced => t('orderPlaced');
  String get riderAssigned => t('riderAssigned');
  String get pickedUp => t('pickedUp');
  String get arrived => t('arrived');
  String get pickup => t('pickup');
  String get destination => t('destination');
  String get item => t('item');
  String get instructions => t('instructions');
  String get customer => t('customer');
  String get phone => t('phone');

  String formatStep(int current, int total) {
    if (locale.languageCode == 'om') return 'Tarkaanfii $current/$total';
    if (locale.languageCode == 'am') return 'ደረጃ $current ከ $total';
    return 'Step $current of $total';
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'om', 'am'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String tr(String key) => AppLocalizations.of(this).translate(key);
}
