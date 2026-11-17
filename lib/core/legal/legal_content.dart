// Privacy Policy and Terms of Service content for the customer app.
//
// Keep this text in sync with the public privacy policy URL entered in the
// Google Play Console (Play requires the same policy to be hosted on the web).
//
// Paragraphs that start with "• " are rendered as bullet points.

/// Company / contact details shown in the legal documents.
/// TODO(before release): confirm these are the real, monitored contact details.
class LegalInfo {
  static const String companyName = 'Balera Delivery';
  static const String supportEmail = 'support@balera.com';
  static const String supportPhone = '+251 91 100 0000';
  static const String address = 'Bale Robe, Oromia, Ethiopia';
  static const int copyrightYear = 2026;
}

enum LegalDocumentType { privacyPolicy, termsOfService }

class LegalSection {
  final String title;
  final List<String> paragraphs;

  const LegalSection(this.title, this.paragraphs);
}

class LegalDocument {
  final String title;
  final String lastUpdated;
  final String intro;
  final List<LegalSection> sections;
  final String contactTitle;
  final String contactBody;

  const LegalDocument({
    required this.title,
    required this.lastUpdated,
    required this.intro,
    required this.sections,
    required this.contactTitle,
    required this.contactBody,
  });
}

class LegalContent {
  static LegalDocument get(LegalDocumentType type, String languageCode) {
    final lang = (languageCode == 'om' || languageCode == 'am') ? languageCode : 'en';
    switch (type) {
      case LegalDocumentType.privacyPolicy:
        return lang == 'om'
            ? _privacyOm
            : lang == 'am'
                ? _privacyAm
                : _privacyEn;
      case LegalDocumentType.termsOfService:
        return lang == 'om'
            ? _termsOm
            : lang == 'am'
                ? _termsAm
                : _termsEn;
    }
  }

  // ===========================================================================
  // PRIVACY POLICY — English
  // ===========================================================================
  static const LegalDocument _privacyEn = LegalDocument(
    title: 'Privacy Policy',
    lastUpdated: 'Last updated: 14 November 2026',
    intro:
        '${LegalInfo.companyName} ("we", "us") provides on-demand package and food delivery. '
        'This Privacy Policy explains what information the ${LegalInfo.companyName} customer app collects, '
        'why we collect it, who we share it with, and the choices you have.',
    sections: [
      LegalSection('Information we collect', [
        '• Account information: your full name, phone number, password (stored only in encrypted form) and, if you provide them, your email address and home address.',
        '• Delivery information: pickup and destination addresses, receiver name and phone number, item type and description, special instructions, and the dishes you order from partner restaurants.',
        '• Location: your precise location, only when you choose "Use GPS" or use delivery tracking while the app is open. We do not collect your location in the background.',
        '• Payment information: the payment method you choose (Telebirr, CBE or Awash Bank) and the photo of the payment receipt you upload. We never ask for or store your bank PIN, card number or mobile-money password.',
        '• Photos: the app accesses your camera or photo gallery only when you choose to upload a payment receipt.',
        '• Technical information: your app language, notification settings and basic error information needed to keep the app working.',
      ]),
      LegalSection('How we use your information', [
        '• To create and secure your account and verify that it is you.',
        '• To process, assign, deliver and track your orders, and to show you your order history.',
        '• To verify your payment receipt and resolve payment questions.',
        '• To send you updates about your delivery, such as rider assignment, pickup and completion.',
        '• To provide customer support, prevent fraud and improve our service.',
      ]),
      LegalSection('How we share your information', [
        'We do not sell your personal information. We share it only as needed to deliver your order:',
        '• With the rider assigned to your delivery: pickup and destination addresses, receiver name and phone number, item details and delivery instructions.',
        '• With the partner restaurant you order from: the dishes you ordered and your order instructions.',
        '• With service providers who help us run the app, such as hosting and push-notification providers (for example Google Firebase), under confidentiality obligations.',
        '• With authorities, when required by Ethiopian law or to protect the safety of our users and riders.',
      ]),
      LegalSection('How long we keep your information', [
        'We keep your account information while your account is active. We keep order and payment records for as long as needed for accounting, legal and dispute-resolution purposes. When this information is no longer needed, we delete or anonymize it.',
      ]),
      LegalSection('How we protect your information', [
        'Passwords are stored in encrypted (hashed) form, and access to the app is protected with secure login tokens. Only authorized staff can access customer data. No system is completely secure, but we work to protect your information and to fix problems quickly.',
      ]),
      LegalSection('Your choices and rights', [
        '• Update your name, phone number, email and address at any time in Profile → Edit Profile.',
        '• Turn location access or notifications on or off at any time in your phone settings. Some features, such as GPS destination, need location access to work.',
        '• Ask us for a copy of your information, or ask us to correct it.',
        '• Delete your account at any time in Profile → Delete account. Your personal information is deleted immediately; anonymous order and payment records we must keep for accounting are no longer linked to you. You can also ask us to delete it using the contact details below.',
      ]),
      LegalSection('Children', [
        'The app is not intended for children under 13, and we do not knowingly collect information from them. If you believe a child has given us personal information, please contact us and we will delete it.',
      ]),
      LegalSection('Changes to this policy', [
        'We may update this policy from time to time. When we make important changes, we will notify you in the app. The "Last updated" date at the top shows when it last changed.',
      ]),
    ],
    contactTitle: 'Contact us',
    contactBody: 'If you have questions about this Privacy Policy or your information, contact us:',
  );

  // ===========================================================================
  // PRIVACY POLICY — Afaan Oromoo
  // ===========================================================================
  static const LegalDocument _privacyOm = LegalDocument(
    title: 'Imaammata Dhuunfaa',
    lastUpdated: 'Haaromsa dhumaa: 14 Sadaasa 2026',
    intro:
        '${LegalInfo.companyName} ("nuti") tajaajila geejjiba meeshaa fi nyaataa ni kenna. '
        'Imaammanni kun odeeffannoo appiin maamilaa ${LegalInfo.companyName} walitti qabu, sababa itti walitti qabnu, '
        'eenyuuf akka qoodnu fi filannoo isin qabdan ibsa.',
    sections: [
      LegalSection('Odeeffannoo nuti walitti qabnu', [
        '• Odeeffannoo herregaa: maqaa guutuu, lakkoofsa bilbilaa, jecha icciitii (bifa icciitiidhaan qofa kuufama) akkasumas yoo kennitan imeelii fi teessoo keessan.',
        '• Odeeffannoo ergaa: bakka fudhatamaa fi bakka geessituu, maqaa fi bilbila nama fudhatuu, akaakuu fi ibsa meeshaa, qajeelfama addaa fi nyaata mana nyaataa irraa ajajattan.',
        '• Bakka: bakka keessan sirrii, yeroo "GPS fayyadami" filattan ykn appiin banamee ergaa hordoftan qofa. Yeroo appiin hin banamne bakka keessan hin walitti qabnu.',
        '• Odeeffannoo kaffaltii: mala kaffaltii filattan (Telebirr, CBE ykn Baankii Awaash) fi suuraa nagahee kaffaltii olkaaftan. PIN baankii, lakkoofsa kaardii ykn jecha icciitii maallaqa mobaayilaa gonkumaa hin gaafannu, hin kuufnu.',
        '• Suuraa: appiin kaameraa ykn galmee suuraa keessanii kan banu yeroo nagahee kaffaltii olkaasuu filattan qofa.',
        '• Odeeffannoo teeknikaa: afaan appii, qindaa\'ina beeksisaa fi odeeffannoo dogoggoraa bu\'uuraa appiin akka hojjetu taasisu.',
      ]),
      LegalSection('Odeeffannoo keessan akkamitti itti fayyadamna', [
        '• Herrega keessan uumuu, eeguu fi eenyummaa keessan mirkaneessuuf.',
        '• Ajaja keessan qopheessuu, mootoraaf ramaduu, geessuu fi hordofuu, akkasumas seenaa ajajaa isinitti agarsiisuuf.',
        '• Nagahee kaffaltii keessanii mirkaneessuu fi gaaffii kaffaltii furuuf.',
        '• Haala ergaa keessanii, kan akka ramaddii mootoraa, fudhachuu fi xumuramuu isinitti beeksisuuf.',
        '• Deeggarsa maamilaa kennuu, gowwoomsaa ittisuu fi tajaajila keenya fooyyessuuf.',
      ]),
      LegalSection('Odeeffannoo keessan eenyuuf qoodna', [
        'Odeeffannoo dhuunfaa keessan hin gurgurru. Kan qoodnu ajaja keessan geessuuf barbaachisaa yoo ta\'e qofa:',
        '• Mootora ergaa keessaniif ramadameef: teessoo fudhatamaa fi geessituu, maqaa fi bilbila nama fudhatuu, ibsa meeshaa fi qajeelfama ergaa.',
        '• Mana nyaataa hiriyaa irraa ajajattaniif: nyaata ajajattan fi qajeelfama ajajaa.',
        '• Dhiyeessitoota tajaajilaa appii hojjechiisuuf nu gargaaran, kan akka kuusaa daataa fi beeksisa (fakkeenyaaf Google Firebase), waadaa icciitii eeguu jala.',
        '• Qaamolee seeraaf, yeroo seerri Itoophiyaa gaafatu ykn nageenya maamiltootaa fi mootorota eeguuf.',
      ]),
      LegalSection('Odeeffannoo hammam turfanna', [
        'Odeeffannoo herregaa yeroo herregni keessan hojii irra jirutti ni kuufna. Galmee ajajaa fi kaffaltii hanga herregaaf, seeraaf fi falmii furuuf barbaachisutti ni kuufna. Yeroo hin barbaachifne ni haqna ykn eenyummaa irraa addaan baasna.',
      ]),
      LegalSection('Odeeffannoo keessan akkamitti eegna', [
        'Jechi icciitii bifa icciitiidhaan (hashed) kuufama, seenseenni appii mallattoo seensa nageenya qabuun eegama. Odeeffannoo maamilaa kan argatu hojjettoota hayyamni kennameef qofa. Sirni guutummaatti nageenya qabu hin jiru, garuu odeeffannoo keessan eeguu fi rakkoo dafnee furuuf ni hojjenna.',
      ]),
      LegalSection('Filannoo fi mirga keessan', [
        '• Maqaa, bilbila, imeelii fi teessoo keessan yeroo barbaaddanitti Profaayilii → Profaayilii Gulaali keessatti haaromsaa.',
        '• Hayyama bakkaa ykn beeksisa qindaa\'ina bilbila keessanii keessatti yeroo barbaaddanitti banaa ykn cufaa. Tajaajilli tokko tokko, kan akka GPS geessituu, hayyama bakkaa barbaada.',
        '• Garagalcha odeeffannoo keessanii akka isiniif kennamu ykn akka sirreeffamu nu gaafadhaa.',
        '• Herrega keessan yeroo barbaaddanitti Profaayilii → Herrega haqi keessatti haquu ni dandeessu. Odeeffannoon dhuunfaa keessan battaluma ni haqama; galmeen ajajaa fi kaffaltii maqaa hin qabne kan herregaaf kuufuu qabnu isin wajjin hin walqabatu. Akkasumas teessoo armaan gadiitiin nu qunnamuun haqsiisuu ni dandeessu.',
      ]),
      LegalSection('Daa\'imman', [
        'Appiin kun daa\'imman umuriin isaanii waggaa 13 gadi ta\'eef kan qophaa\'e miti, odeeffannoo isaanii beekaa hin walitti qabnu. Daa\'imni odeeffannoo dhuunfaa nuuf kenneera jettanii yoo yaaddan, nu qunnamaa; ni haqna.',
      ]),
      LegalSection('Jijjiirama imaammata kanaa', [
        'Imaammata kana yeroo yeroodhaan haaromsuu dandeenya. Jijjiirama guddaa yoo goone appii keessatti isin beeksifna. Guyyaan "Haaromsa dhumaa" gubbaa jiru yeroo dhumaa itti jijjiirame agarsiisa.',
      ]),
    ],
    contactTitle: 'Nu qunnamaa',
    contactBody: 'Waa\'ee imaammata kanaa ykn odeeffannoo keessanii gaaffii yoo qabaattan, nu qunnamaa:',
  );

  // ===========================================================================
  // PRIVACY POLICY — Amharic
  // ===========================================================================
  static const LegalDocument _privacyAm = LegalDocument(
    title: 'የግላዊነት ፖሊሲ',
    lastUpdated: 'የመጨረሻ ማሻሻያ፡ ኅዳር 14 ቀን 2026',
    intro:
        '${LegalInfo.companyName} ("እኛ") የጥቅል እና የምግብ ማድረስ አገልግሎት ይሰጣል። '
        'ይህ የግላዊነት ፖሊሲ የ${LegalInfo.companyName} የደንበኛ መተግበሪያ የሚሰበስበውን መረጃ፣ የምንሰበስብበትን ምክንያት፣ '
        'ለማን እንደምናጋራ እና ያሉዎትን ምርጫዎች ያብራራል።',
    sections: [
      LegalSection('የምንሰበስበው መረጃ', [
        '• የመለያ መረጃ፡ ሙሉ ስምዎ፣ ስልክ ቁጥርዎ፣ የይለፍ ቃልዎ (በተመሰጠረ መልኩ ብቻ የሚቀመጥ) እና ካቀረቡ ኢሜይልዎ እና የቤት አድራሻዎ።',
        '• የማድረሻ መረጃ፡ የመነሻ እና የመድረሻ አድራሻዎች፣ የተቀባዩ ስም እና ስልክ ቁጥር፣ የእቃው አይነት እና መግለጫ፣ ልዩ መመሪያዎች እና ከአጋር ምግብ ቤቶች የሚያዟቸው ምግቦች።',
        '• አካባቢ፡ ትክክለኛ አካባቢዎ፣ "GPS ተጠቀም"ን ሲመርጡ ወይም መተግበሪያው ክፍት ሆኖ ማድረሻን ሲከታተሉ ብቻ። መተግበሪያው ዝግ ሆኖ አካባቢዎን አንሰበስብም።',
        '• የክፍያ መረጃ፡ የመረጡት የክፍያ ዘዴ (ቴሌብር፣ ንግድ ባንክ ወይም አዋሽ ባንክ) እና የሚጭኑት የክፍያ ደረሰኝ ፎቶ። የባንክ ፒን፣ የካርድ ቁጥር ወይም የሞባይል ገንዘብ የይለፍ ቃል በፍጹም አንጠይቅም፣ አናስቀምጥም።',
        '• ፎቶዎች፡ መተግበሪያው ካሜራዎን ወይም የፎቶ ማዕከልዎን የሚከፍተው የክፍያ ደረሰኝ ለመጫን ሲመርጡ ብቻ ነው።',
        '• ቴክኒካዊ መረጃ፡ የመተግበሪያ ቋንቋ፣ የማሳወቂያ ቅንብሮች እና መተግበሪያው እንዲሰራ የሚያስፈልግ መሰረታዊ የስህተት መረጃ።',
      ]),
      LegalSection('መረጃዎን እንዴት እንጠቀማለን', [
        '• መለያዎን ለመፍጠር፣ ለመጠበቅ እና ማንነትዎን ለማረጋገጥ።',
        '• ትዕዛዝዎን ለማስኬድ፣ ለሹፌር ለመመደብ፣ ለማድረስ እና ለመከታተል እንዲሁም የትዕዛዝ ታሪክዎን ለማሳየት።',
        '• የክፍያ ደረሰኝዎን ለማረጋገጥ እና የክፍያ ጥያቄዎችን ለመፍታት።',
        '• ስለ ማድረሻዎ እንደ ሹፌር ምደባ፣ መውሰድ እና ማጠናቀቅ ያሉ ማሳወቂያዎችን ለመላክ።',
        '• የደንበኛ ድጋፍ ለመስጠት፣ ማጭበርበርን ለመከላከል እና አገልግሎታችንን ለማሻሻል።',
      ]),
      LegalSection('መረጃዎን ለማን እናጋራለን', [
        'የግል መረጃዎን አንሸጥም። የምናጋራው ትዕዛዝዎን ለማድረስ በሚያስፈልግ መጠን ብቻ ነው፡',
        '• ለማድረሻዎ ለተመደበው ሹፌር፡ የመነሻ እና የመድረሻ አድራሻዎች፣ የተቀባዩ ስም እና ስልክ ቁጥር፣ የእቃው ዝርዝር እና የማድረሻ መመሪያዎች።',
        '• ለሚያዙበት አጋር ምግብ ቤት፡ ያዘዟቸው ምግቦች እና የትዕዛዝ መመሪያዎች።',
        '• መተግበሪያውን እንድናስኬድ ለሚረዱን አገልግሎት ሰጪዎች፣ ለምሳሌ የመረጃ ማስቀመጫ እና የማሳወቂያ አገልግሎቶች (እንደ Google Firebase)፣ በምስጢር ጥበቃ ግዴታ ስር።',
        '• ለባለሥልጣናት፣ የኢትዮጵያ ሕግ ሲጠይቅ ወይም የተጠቃሚዎቻችንን እና የሹፌሮቻችንን ደህንነት ለመጠበቅ።',
      ]),
      LegalSection('መረጃዎን ለምን ያህል ጊዜ እናስቀምጣለን', [
        'መለያዎ ንቁ እስከሆነ ድረስ የመለያ መረጃዎን እናስቀምጣለን። የትዕዛዝ እና የክፍያ መዝገቦችን ለሂሳብ፣ ለሕግ እና አለመግባባትን ለመፍታት እስከሚያስፈልግ ድረስ እናስቀምጣለን። ከዚያ በኋላ እንሰርዛለን ወይም ማንነትን የማይገልጽ እናደርገዋለን።',
      ]),
      LegalSection('መረጃዎን እንዴት እንጠብቃለን', [
        'የይለፍ ቃሎች በተመሰጠረ (hashed) መልኩ ይቀመጣሉ፣ ወደ መተግበሪያው መግባትም በደህንነቱ የተጠበቀ የመግቢያ ቶከን ይጠበቃል። የደንበኛ መረጃን የሚያዩት የተፈቀደላቸው ሠራተኞች ብቻ ናቸው። ሙሉ በሙሉ ደህንነቱ የተጠበቀ ሥርዓት የለም፣ ነገር ግን መረጃዎን ለመጠበቅ እና ችግሮችን በፍጥነት ለማስተካከል እንሠራለን።',
      ]),
      LegalSection('ምርጫዎችዎ እና መብቶችዎ', [
        '• ስምዎን፣ ስልክ ቁጥርዎን፣ ኢሜይልዎን እና አድራሻዎን በማንኛውም ጊዜ በመገለጫ → መገለጫ አስተካክል ውስጥ ያዘምኑ።',
        '• የአካባቢ ፍቃድን ወይም ማሳወቂያዎችን በስልክዎ ቅንብሮች ውስጥ በማንኛውም ጊዜ ያብሩ ወይም ያጥፉ። እንደ GPS መድረሻ ያሉ አንዳንድ አገልግሎቶች የአካባቢ ፍቃድ ያስፈልጋቸዋል።',
        '• የመረጃዎን ቅጂ እንድንሰጥዎ ወይም እንድናስተካክል ይጠይቁን።',
        '• መለያዎን በማንኛውም ጊዜ በመገለጫ → መለያ ሰርዝ ውስጥ መሰረዝ ይችላሉ። የግል መረጃዎ ወዲያውኑ ይሰረዛል፤ ለሂሳብ ማስቀመጥ ያለብን ማንነትን የማይገልጹ የትዕዛዝ እና የክፍያ መዝገቦች ከእርስዎ ጋር አይያያዙም። እንዲሁም ከታች ባሉት አድራሻዎች አግኝተውን እንድንሰርዝ መጠየቅ ይችላሉ።',
      ]),
      LegalSection('ልጆች', [
        'መተግበሪያው ከ13 ዓመት በታች ለሆኑ ልጆች የታሰበ አይደለም፣ መረጃቸውንም አውቀን አንሰበስብም። አንድ ልጅ የግል መረጃ እንደሰጠን ካመኑ ያግኙን፤ እንሰርዘዋለን።',
      ]),
      LegalSection('በዚህ ፖሊሲ ላይ የሚደረጉ ለውጦች', [
        'ይህንን ፖሊሲ ከጊዜ ወደ ጊዜ ልናሻሽለው እንችላለን። ጠቃሚ ለውጦች ሲኖሩ በመተግበሪያው ውስጥ እናሳውቅዎታለን። ከላይ ያለው "የመጨረሻ ማሻሻያ" ቀን መቼ እንደተቀየረ ያሳያል።',
      ]),
    ],
    contactTitle: 'ያግኙን',
    contactBody: 'ስለዚህ ፖሊሲ ወይም ስለ መረጃዎ ጥያቄ ካለዎት ያግኙን፡',
  );

  // ===========================================================================
  // TERMS OF SERVICE — English
  // ===========================================================================
  static const LegalDocument _termsEn = LegalDocument(
    title: 'Terms of Service',
    lastUpdated: 'Last updated: 14 November 2026',
    intro:
        'These Terms of Service ("Terms") are an agreement between you and ${LegalInfo.companyName}. '
        'By creating an account or using the ${LegalInfo.companyName} customer app, you agree to these Terms. '
        'If you do not agree, please do not use the app.',
    sections: [
      LegalSection('Our service', [
        '${LegalInfo.companyName} connects you with independent riders to deliver packages, and with partner restaurants to order and deliver food. Service availability, delivery areas and delivery times may vary.',
      ]),
      LegalSection('Your account', [
        '• You must provide accurate information, including a phone number where you or the receiver can be reached.',
        '• Keep your password private. You are responsible for activity on your account.',
        '• You must be at least 13 years old to use the app.',
      ]),
      LegalSection('Orders, prices and payment', [
        '• The price of your order, including the delivery fee and any discount, is shown before you submit it.',
        '• Payment is made by transfer to the account shown in the app (Telebirr, CBE or Awash Bank), followed by uploading the payment receipt.',
        '• Your order is processed after your payment is verified. Submitting a false or edited receipt will lead to cancellation of the order and may lead to suspension of your account.',
        '• Promo codes are subject to their own conditions and may be withdrawn at any time.',
      ]),
      LegalSection('Prohibited items', [
        'You must not use the service to send illegal items, drugs, weapons, explosives, flammable or hazardous materials, stolen goods, or any item that breaks Ethiopian law. Riders may refuse any item they believe is unsafe or prohibited.',
      ]),
      LegalSection('Delivery and handover', [
        '• Every delivery is completed with a 6-digit OTP or QR code that only you can see in the app.',
        '• Give the code to the rider only after you have received and checked your package. Sharing the code confirms that the delivery is complete.',
        '• Make sure the destination address and receiver phone number are correct so the rider can reach you.',
      ]),
      LegalSection('Cancellations and refunds', [
        '• You can cancel an order in the app while it is still waiting for a rider.',
        '• After a rider has been assigned, cancellation may not be possible. Please contact support.',
        '• If you paid for an order that is cancelled or could not be delivered, contact support and we will review it and arrange a refund where appropriate.',
      ]),
      LegalSection('Partner restaurants', [
        'Food is prepared by our partner restaurants, which are responsible for the quality, ingredients and preparation of their food. If there is a problem with your food order, contact support and we will help resolve it with the restaurant.',
      ]),
      LegalSection('Acceptable use', [
        'Do not misuse the app, interfere with its operation, harass riders or staff, or try to access other users\' information. We may suspend or close accounts that break these Terms.',
      ]),
      LegalSection('Limitation of liability', [
        'We work to provide a reliable service, but the app is provided "as is". To the extent permitted by law, ${LegalInfo.companyName} is not liable for indirect losses or for delays caused by events outside our reasonable control, such as weather, traffic or network outages.',
      ]),
      LegalSection('Changes and governing law', [
        'We may update these Terms. We will notify you in the app about important changes, and continued use of the app means you accept the updated Terms. These Terms are governed by the laws of the Federal Democratic Republic of Ethiopia.',
      ]),
    ],
    contactTitle: 'Contact us',
    contactBody: 'If you have questions about these Terms, contact us:',
  );

  // ===========================================================================
  // TERMS OF SERVICE — Afaan Oromoo
  // ===========================================================================
  static const LegalDocument _termsOm = LegalDocument(
    title: 'Waliigaltee Tajaajilaa',
    lastUpdated: 'Haaromsa dhumaa: 14 Sadaasa 2026',
    intro:
        'Waliigalteen tajaajilaa kun ("Waliigaltee") isinii fi ${LegalInfo.companyName} gidduutti kan raawwatamudha. '
        'Herrega uumuun ykn appii maamilaa ${LegalInfo.companyName} fayyadamuun waliigaltee kana ni fudhattu. '
        'Yoo hin fudhanne, appii kana hin fayyadaminaa.',
    sections: [
      LegalSection('Tajaajila keenya', [
        '${LegalInfo.companyName} meeshaa geessisuuf mootorota walabaa wajjin, akkasumas nyaata ajajachuu fi geessisuuf manneen nyaataa hiriyaa wajjin isin wal qunnamsiisa. Argamuun tajaajilaa, naannoo geejjibaa fi yeroon geessuu garaagarummaa qabaachuu danda\'a.',
      ]),
      LegalSection('Herrega keessan', [
        '• Odeeffannoo sirrii kennuu qabdu, lakkoofsa bilbilaa isin ykn namni fudhatu itti argamu dabalatee.',
        '• Jecha icciitii keessan dhoksaa. Gocha herrega keessan irratti raawwatamuuf itti gaafatamummaan keessan.',
        '• Appii fayyadamuuf umuriin keessan yoo xiqqaate waggaa 13 ta\'uu qaba.',
      ]),
      LegalSection('Ajaja, gatii fi kaffaltii', [
        '• Gatiin ajaja keessanii, kaffaltii geejjibaa fi hir\'ifama kamiyyuu dabalatee, osoo hin ergin dura isinitti agarsiifama.',
        '• Kaffaltiin herrega appii keessatti agarsiifametti (Telebirr, CBE ykn Baankii Awaash) dabarsuun, itti aansee nagahee kaffaltii olkaasuun raawwatama.',
        '• Ajajni keessan kan hojjetamu erga kaffaltiin keessan mirkanaa\'ee booda. Nagahee sobaa ykn jijjiirame erguun ajajni akka haqamu, herregni keessanis akka dhaabbatu taasisuu danda\'a.',
        '• Koodiiwwan hir\'ifamaa haala mataa isaanii qabu, yeroo kamiyyuu kaafamuu danda\'u.',
      ]),
      LegalSection('Meeshaalee dhorkaman', [
        'Tajaajila kana meeshaalee seeraan ala, araada, meeshaa waraanaa, dhohaa, wantoota ibiddaan qabatan ykn balaa qaban, meeshaa hatame ykn wanta seera Itoophiyaa cabsu kamiyyuu erguuf fayyadamuu hin qabdan. Mootoronni meeshaa nageenya hin qabne ykn dhorkame jedhanii yaadan diduu ni danda\'u.',
      ]),
      LegalSection('Geessuu fi harka kennuu', [
        '• Ergaan hundi koodii OTP lakkoofsa 6 ykn koodii QR isin qofti appii keessatti argitaniin xumurama.',
        '• Koodii kana mootoraaf kan kennitan erga ergaa keessan fudhattanii mirkaneeffattanii booda qofa. Koodii kennuun ergaan xumuramuu isaa mirkaneessa.',
        '• Mootorri akka isin argatuuf, teessoon geessituu fi bilbilli nama fudhatuu sirrii ta\'uu isaa mirkaneeffadhaa.',
      ]),
      LegalSection('Haquu fi maallaqa deebisuu', [
        '• Ajaja yeroo ammallee mootora eegaa jiru appii keessatti haquu ni dandeessu.',
        '• Erga mootorri ramadamee booda haquun hin danda\'amu ta\'a. Deeggarsa qunnamaa.',
        '• Ajaja haqame ykn geessuun hin danda\'amneef yoo kaffaltan, deeggarsa qunnamaa; ni ilaalla, yoo barbaachise maallaqa ni deebisna.',
      ]),
      LegalSection('Manneen nyaataa hiriyaa', [
        'Nyaanni kan qophaa\'u manneen nyaataa hiriyaa keenyaan; qulqullina, qabiyyee fi qophii nyaata isaaniitiif isaantu itti gaafatama. Ajaja nyaataa keessan irratti rakkoon yoo jiraate, deeggarsa qunnamaa; mana nyaataa wajjin furuuf isin gargaarra.',
      ]),
      LegalSection('Itti fayyadama sirrii', [
        'Appii hin dogoggorsinaa, hojii isaa hin gufachiisinaa, mootorota ykn hojjettoota hin miidhinaa, odeeffannoo maamiltoota biroo argachuuf hin yaalinaa. Herrega waliigaltee kana cabsu dhaabuu ykn cufuu ni dandeenya.',
      ]),
      LegalSection('Daangaa itti gaafatamummaa', [
        'Tajaajila amanamaa kennuuf ni hojjenna, garuu appiin akkuma jirutti kenname. Hamma seerri hayyamutti, ${LegalInfo.companyName} kasaaraa kallattii hin taaneef ykn turtii wantoota to\'annoo keenyaan ala ta\'aniin, kan akka haala qilleensaa, tiraafikaa ykn addaan citiinsa neetworkii, dhufuuf itti hin gaafatamu.',
      ]),
      LegalSection('Jijjiirama fi seera hojii irra oolu', [
        'Waliigaltee kana haaromsuu dandeenya. Jijjiirama guddaa appii keessatti isin beeksifna; appii itti fayyadamuu itti fufuun waliigaltee haaromfame fudhachuu keessan agarsiisa. Waliigalteen kun seera Rippabliika Federaalawaa Dimokiraatawaa Itoophiyaatiin bulfama.',
      ]),
    ],
    contactTitle: 'Nu qunnamaa',
    contactBody: 'Waa\'ee waliigaltee kanaa gaaffii yoo qabaattan, nu qunnamaa:',
  );

  // ===========================================================================
  // TERMS OF SERVICE — Amharic
  // ===========================================================================
  static const LegalDocument _termsAm = LegalDocument(
    title: 'የአገልግሎት ውሎች',
    lastUpdated: 'የመጨረሻ ማሻሻያ፡ ኅዳር 14 ቀን 2026',
    intro:
        'እነዚህ የአገልግሎት ውሎች ("ውሎች") በእርስዎ እና በ${LegalInfo.companyName} መካከል የሚደረግ ስምምነት ናቸው። '
        'መለያ በመፍጠር ወይም የ${LegalInfo.companyName} የደንበኛ መተግበሪያን በመጠቀም በእነዚህ ውሎች ይስማማሉ። '
        'ካልተስማሙ እባክዎ መተግበሪያውን አይጠቀሙ።',
    sections: [
      LegalSection('አገልግሎታችን', [
        '${LegalInfo.companyName} ጥቅሎችን ለማድረስ ከገለልተኛ ሹፌሮች ጋር፣ ምግብ ለማዘዝ እና ለማድረስ ደግሞ ከአጋር ምግብ ቤቶች ጋር ያገናኝዎታል። የአገልግሎት ተደራሽነት፣ የማድረሻ አካባቢዎች እና የማድረሻ ጊዜዎች ሊለያዩ ይችላሉ።',
      ]),
      LegalSection('መለያዎ', [
        '• እርስዎ ወይም ተቀባዩ የሚገኙበትን ስልክ ቁጥር ጨምሮ ትክክለኛ መረጃ ማቅረብ አለብዎት።',
        '• የይለፍ ቃልዎን በምስጢር ይያዙ። በመለያዎ ላይ ለሚደረጉ ተግባራት ኃላፊነቱ የእርስዎ ነው።',
        '• መተግበሪያውን ለመጠቀም ቢያንስ 13 ዓመት መሆን አለብዎት።',
      ]),
      LegalSection('ትዕዛዞች፣ ዋጋዎች እና ክፍያ', [
        '• የትዕዛዝዎ ዋጋ፣ የማድረሻ ክፍያን እና ማንኛውንም ቅናሽ ጨምሮ፣ ከማስገባትዎ በፊት ይታያል።',
        '• ክፍያ የሚፈጸመው በመተግበሪያው ውስጥ ወደሚታየው ሂሳብ (ቴሌብር፣ ንግድ ባንክ ወይም አዋሽ ባንክ) በማስተላለፍ እና የክፍያ ደረሰኙን በመጫን ነው።',
        '• ትዕዛዝዎ የሚስተናገደው ክፍያዎ ከተረጋገጠ በኋላ ነው። ሐሰተኛ ወይም የተቀየረ ደረሰኝ ማስገባት ትዕዛዙ እንዲሰረዝ እና መለያዎ እንዲታገድ ሊያደርግ ይችላል።',
        '• የቅናሽ ኮዶች የራሳቸው ሁኔታዎች አሏቸው፣ በማንኛውም ጊዜም ሊነሱ ይችላሉ።',
      ]),
      LegalSection('የተከለከሉ እቃዎች', [
        'አገልግሎቱን ሕገወጥ እቃዎችን፣ አደንዛዥ ዕፆችን፣ የጦር መሳሪያዎችን፣ ፈንጂዎችን፣ ተቀጣጣይ ወይም አደገኛ ቁሳቁሶችን፣ የተሰረቁ እቃዎችን ወይም የኢትዮጵያን ሕግ የሚጥስ ማንኛውንም እቃ ለመላክ መጠቀም የለብዎትም። ሹፌሮች ደህንነቱ ያልተጠበቀ ወይም የተከለከለ ነው ብለው የሚያምኑትን እቃ ሊከለክሉ ይችላሉ።',
      ]),
      LegalSection('ማድረስ እና ማስረከብ', [
        '• እያንዳንዱ ማድረሻ የሚጠናቀቀው እርስዎ ብቻ በመተግበሪያው ውስጥ በሚያዩት ባለ 6 አሃዝ OTP ወይም QR ኮድ ነው።',
        '• ኮዱን ለሹፌሩ የሚሰጡት እቃዎን ተቀብለው ካረጋገጡ በኋላ ብቻ ነው። ኮዱን መስጠት ማድረሻው መጠናቀቁን ያረጋግጣል።',
        '• ሹፌሩ እንዲያገኝዎ የመድረሻ አድራሻው እና የተቀባዩ ስልክ ቁጥር ትክክል መሆናቸውን ያረጋግጡ።',
      ]),
      LegalSection('መሰረዝ እና ገንዘብ ተመላሽ', [
        '• ትዕዛዙ ገና ሹፌር እየጠበቀ እያለ በመተግበሪያው ውስጥ መሰረዝ ይችላሉ።',
        '• ሹፌር ከተመደበ በኋላ መሰረዝ ላይቻል ይችላል። እባክዎ ድጋፍን ያግኙ።',
        '• ለተሰረዘ ወይም ሊደርስ ላልቻለ ትዕዛዝ ከከፈሉ ድጋፍን ያግኙ፤ እንመረምራለን፣ አስፈላጊ ከሆነም ገንዘቡን እንመልሳለን።',
      ]),
      LegalSection('አጋር ምግብ ቤቶች', [
        'ምግብ የሚዘጋጀው በአጋር ምግብ ቤቶቻችን ሲሆን ለምግባቸው ጥራት፣ ግብዓት እና ዝግጅት ኃላፊነቱ የእነሱ ነው። በምግብ ትዕዛዝዎ ላይ ችግር ካለ ድጋፍን ያግኙ፤ ከምግብ ቤቱ ጋር ለመፍታት እንረዳዎታለን።',
      ]),
      LegalSection('ተገቢ አጠቃቀም', [
        'መተግበሪያውን አላግባብ አይጠቀሙ፣ ሥራውን አያስተጓጉሉ፣ ሹፌሮችን ወይም ሠራተኞችን አያስቸግሩ፣ የሌሎች ተጠቃሚዎችን መረጃ ለማግኘት አይሞክሩ። እነዚህን ውሎች የሚጥሱ መለያዎችን ልናግድ ወይም ልንዘጋ እንችላለን።',
      ]),
      LegalSection('የኃላፊነት ገደብ', [
        'አስተማማኝ አገልግሎት ለመስጠት እንሠራለን፣ ነገር ግን መተግበሪያው "እንዳለ" ይቀርባል። ሕግ በሚፈቅደው መጠን፣ ${LegalInfo.companyName} ለተዘዋዋሪ ኪሳራዎች ወይም ከቁጥጥራችን ውጪ በሆኑ ሁኔታዎች፣ እንደ የአየር ሁኔታ፣ የትራፊክ ወይም የኔትወርክ መቋረጥ ለሚፈጠሩ መዘግየቶች ኃላፊነት አይወስድም።',
      ]),
      LegalSection('ለውጦች እና የሚገዛው ሕግ', [
        'እነዚህን ውሎች ልናሻሽላቸው እንችላለን። ስለ ጠቃሚ ለውጦች በመተግበሪያው ውስጥ እናሳውቅዎታለን፤ መተግበሪያውን መጠቀም መቀጠልዎ የተሻሻሉትን ውሎች መቀበልዎን ያሳያል። እነዚህ ውሎች በኢትዮጵያ ፌዴራላዊ ዴሞክራሲያዊ ሪፐብሊክ ሕጎች ይገዛሉ።',
      ]),
    ],
    contactTitle: 'ያግኙን',
    contactBody: 'ስለእነዚህ ውሎች ጥያቄ ካለዎት ያግኙን፡',
  );
}
