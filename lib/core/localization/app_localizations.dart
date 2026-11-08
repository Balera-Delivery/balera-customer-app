import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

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
    'en': {
      // General / App
      'appName': 'Balerra Delivery',
      'tagline': 'Fast, Reliable & Secure Deliveries',
      'selectLanguage': 'Select Language',
      'chooseLanguageDesc': 'Choose your preferred language for the application',
      'language': 'Language',
      'english': 'English',
      'afaanOromo': 'Afaan Oromoo',
      'amharic': 'አማርኛ',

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
      'logoutConfirmTitle': 'Log Out of Balerra?',
      'logoutConfirmMessage': 'Are you sure you want to log out of your account?',
      'verifiedCustomer': 'Verified Customer',

      // Home Services & Promo
      'specialPromo': 'SPECIAL PROMO',
      'saveOnOrders': 'Save on Orders',
      'promoSubtitle': 'Apply promo codes at checkout for instant discounts & free delivery!',
      'ourServices': 'Our Services',
      'servicesSubtitle': 'Fast pickup & on-demand courier in Bale Robe',
      'parcelDelivery': 'Parcel Delivery',
      'parcelSubtitle': 'Items, boxes & packages',
      'foodDelivery': 'Food & Drinks',
      'foodSubtitle': 'Local restaurants & cafes',
      'documentDelivery': 'Documents',
      'documentSubtitle': 'Urgent papers & letters',
      'expressDelivery': 'Express Courier',
      'expressSubtitle': 'Direct priority drop-off',

      // Deliveries on Home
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
      'viewAll': 'View All',
      'noPastDeliveries': 'No past deliveries yet',

      // Delivery Form & Verification
      'pickupLocation': 'Pickup Location',
      'destinationLocation': 'Destination Location',
      'itemCategory': 'Item Category',
      'itemDescription': 'Item Description',
      'receiverName': 'Receiver Name',
      'receiverPhone': 'Receiver Phone',
      'specialInstructions': 'Special Instructions (Optional)',
      'submitRequest': 'Submit Delivery Request',
      'deliveryOtp': 'Delivery OTP',
      'otpInstruction': 'Provide this One-Time Password to your rider upon arrival to complete delivery.',
      'riderHasArrived': 'Rider Has Arrived!',
      'riderArrivedSub': 'Show this 4-digit code to complete the handoff safely.',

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
      'aboutUs': 'About Balerra Delivery',
      'aboutUsSub': 'Learn about our services across Bale Robe and beyond',
      'privacyPolicy': 'Privacy Policy',
      'termsOfService': 'Terms of Service',

      // Common Controls
      'cancel': 'Cancel',
      'save': 'Save',
      'confirm': 'Confirm',
      'ok': 'OK',
      'continueText': 'Continue',
      'back': 'Back',
      'all': 'All',
      'inProgress': 'In Progress',
      'completed': 'Completed',
      'cancelled': 'Cancelled',
      'clearAll': 'Clear All',
      'clearNotificationsTitle': 'Clear All Notifications?',
      'clearNotificationsMsg': 'Are you sure you want to delete all notifications?',
      'noNotifications': 'No notifications yet',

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
    },

    'om': {
      // General / App
      'appName': 'Balerra Delivery',
      'tagline': 'Ergaa Saffisaa, Amanamaa fi Nageenya Qabu',
      'selectLanguage': 'Afaan Filadhaa',
      'chooseLanguageDesc': 'Afaan ittiin fayyadamuu barbaaddan filadhaa',
      'language': 'Afaan',
      'english': 'English',
      'afaanOromo': 'Afaan Oromoo',
      'amharic': 'አማርኛ',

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
      'logoutConfirmTitle': 'Balerra keessaa ba\'uu barbaadduu?',
      'logoutConfirmMessage': 'Herrega keessan keessaa ba\'uu keessan mirkaneeffattuu?',
      'verifiedCustomer': 'Maamila Mirkanaa\'e',

      // Home Services & Promo
      'specialPromo': 'BEEKSISA ADDAA',
      'saveOnOrders': 'Baasii Hir\'isi',
      'promoSubtitle': 'Koodii beeksisaa galchuun hir\'ifama saffisaa fi ergaa bilisaa argadhaa!',
      'ourServices': 'Tajaajiloota Keenya',
      'servicesSubtitle': 'Fudhatama saffisaa fi tajaajila ergaa Baalee Roobee',
      'parcelDelivery': 'Ergaa Paarkazii',
      'parcelSubtitle': 'Meeshaalee, saanduqa fi paakeejii',
      'foodDelivery': 'Nyaata & Dhugaatii',
      'foodSubtitle': 'Maniin nyaataa fi kaaffee naannoo',
      'documentDelivery': 'Sanadoota',
      'documentSubtitle': 'Waraqaalee fi xalayaalee ariifachiisoo',
      'expressDelivery': 'Ergaa Saffisaa',
      'expressSubtitle': 'Kallattiin dursa kennuun geessuu',

      // Deliveries on Home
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
      'viewAll': 'Hunda Ilaali',
      'noPastDeliveries': 'Ergaan darbe hin jiru',

      // Delivery Form & Verification
      'pickupLocation': 'Bakka Fudhatamaa',
      'destinationLocation': 'Bakka Geessituu',
      'itemCategory': 'Gosa Meeshaa',
      'itemDescription': 'Ibsa Meeshaa',
      'receiverName': 'Maqaa Fudhataa',
      'receiverPhone': 'Bilbila Fudhataa',
      'specialInstructions': 'Qajeelfama Addaa (Filannoo)',
      'submitRequest': 'Ergaa Gaafadhaa',
      'deliveryOtp': 'OTP Ergaa',
      'otpInstruction': 'Ergaa xumuruuf yeroo inni ga\'u koodii kana namicha ergaa geessuuf kennaa.',
      'riderHasArrived': 'Geessituun Ga\'eera!',
      'riderArrivedSub': 'Nageenyaan walharkaa fuudhuuf koodii lakkoofsa 4 kana agarsiisaa.',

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
      'aboutUs': 'Waa\'ee Balerra Delivery',
      'aboutUsSub': 'Tajaajila keenya Baalee Roobee fi naannoo ishee baruuf',
      'privacyPolicy': 'Imaammata Nageenyaa',
      'termsOfService': 'Waliigaltee Tajaajilaa',

      // Common Controls
      'cancel': 'Dhiisi',
      'save': 'Olkaawi',
      'confirm': 'Mirkaneessi',
      'ok': 'TOLE',
      'continueText': 'Itti Fufi',
      'back': 'Duubatti',
      'all': 'Hunda',
      'inProgress': 'Hojjetamaa jira',
      'completed': 'Xumurame',
      'cancelled': 'Haqame',
      'clearAll': 'Hunda Haaqi',
      'clearNotificationsTitle': 'Beeksisa hunda haquu barbaadduu?',
      'clearNotificationsMsg': 'Beeksisa hundumaa haquu keessan mirkaneeffattuu?',
      'noNotifications': 'Ammaaf beeksisni hin jiru',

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
    },

    'am': {
      // General / App
      'appName': 'ባሌራ ዴሊቨሪ',
      'tagline': 'ፈጣን፣ አስተማማኝ እና ደህንነቱ የተጠበቀ ማድረሻ',
      'selectLanguage': 'ቋንቋ ይምረጡ',
      'chooseLanguageDesc': 'ለመተግበሪያው የሚመርጡትን ቋንቋ ይምረጡ',
      'language': 'ቋንቋ',
      'english': 'English',
      'afaanOromo': 'Afaan Oromoo',
      'amharic': 'አማርኛ',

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
      'logoutConfirmTitle': 'ከባሌራ መውጣት ይፈልጋሉ?',
      'logoutConfirmMessage': 'እርግጠኛ ነዎት ከመለያዎ መውጣት ይፈልጋሉ?',
      'verifiedCustomer': 'የተረጋገጠ ደንበኛ',

      // Home Services & Promo
      'specialPromo': 'ልዩ ቅናሽ',
      'saveOnOrders': 'በቅናሽ እዘዙ',
      'promoSubtitle': 'በቼክአውት ወቅት የፕሮሞ ኮድ በመጠቀም ቅናሾችን እና ነፃ ማድረሻዎችን ያግኙ!',
      'ourServices': 'አገልግሎቶቻችን',
      'servicesSubtitle': 'ፈጣን ማንሳት እና የፖስታ አገልግሎት በባሌ ሮቤ',
      'parcelDelivery': 'የእቃ ማድረሻ',
      'parcelSubtitle': 'እቃዎች፣ ጥቅሎች እና ሳጥኖች',
      'foodDelivery': 'ምግብና መጠጦች',
      'foodSubtitle': 'የአካባቢው ሬስቶራንቶች እና ካፌዎች',
      'documentDelivery': 'ሰነዶች',
      'documentSubtitle': 'አስቸኳይ ወረቀቶችና ደብዳቤዎች',
      'expressDelivery': 'ፈጣን ፖስታ',
      'expressSubtitle': 'ቀጥታ ቅድሚያ የሚሰጠው ማድረሻ',

      // Deliveries on Home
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
      'viewAll': 'ሁሉንም ይመልከቱ',
      'noPastDeliveries': 'እስካሁን ምንም ያለፉ ማድረሻዎች የሉም',

      // Delivery Form & Verification
      'pickupLocation': 'የመነሻ ቦታ',
      'destinationLocation': 'የመድረሻ ቦታ',
      'itemCategory': 'የእቃው ዓይነት',
      'itemDescription': 'የእቃው ዝርዝር',
      'receiverName': 'የተቀባይ ስም',
      'receiverPhone': 'የተቀባይ ስልክ',
      'specialInstructions': 'ልዩ መመሪያ (አማራጭ)',
      'submitRequest': 'የማድረሻ ጥያቄውን ላክ',
      'deliveryOtp': 'የማድረሻ OTP',
      'otpInstruction': 'ማድረሻውን ለማጠናቀቅ ሹፌሩ ሲደርስ ይህን OTP ይስጡት።',
      'riderHasArrived': 'ሹፌሩ ደርሷል!',
      'riderArrivedSub': 'ርክክቡን በደህና ለማጠናቀቅ ይህን ባለ 4 አሃዝ ኮድ ያሳዩ።',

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

      // Common Controls
      'cancel': 'ይቅር',
      'save': 'አስቀምጥ',
      'confirm': 'አረጋግጥ',
      'ok': 'እሺ',
      'continueText': 'ይቀጥሉ',
      'back': 'ተመለስ',
      'all': 'ሁሉም',
      'inProgress': 'በሂደት ላይ',
      'completed': 'የተጠናቀቀ',
      'cancelled': 'የተሰረዘ',
      'clearAll': 'ሁሉንም አጽዳ',
      'clearNotificationsTitle': 'ሁሉንም ማሳወቂያዎች ማጽዳት ይፈልጋሉ?',
      'clearNotificationsMsg': 'እርግጠኛ ነዎት ሁሉንም ማሳወቂያዎች መሰረዝ ይፈልጋሉ?',
      'noNotifications': 'እስካሁን ምንም ማሳወቂያዎች የሉም',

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
    },
  };

  String translate(String key) {
    final langCode = locale.languageCode;
    return _localizedValues[langCode]?[key] ??
        _localizedValues['en']?[key] ??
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

  String get specialPromo => t('specialPromo');
  String get saveOnOrders => t('saveOnOrders');
  String get promoSubtitle => t('promoSubtitle');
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
  String get step1 => t('step1');
  String get step2 => t('step2');
  String get step3 => t('step3');
  String get all => t('all');
  String get inProgress => t('inProgress');
  String get completed => t('completed');
  String get cancelled => t('cancelled');
  String get clearAll => t('clearAll');
  String get clearNotificationsTitle => t('clearNotificationsTitle');
  String get clearNotificationsMsg => t('clearNotificationsMsg');
  String get noNotifications => t('noNotifications');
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
