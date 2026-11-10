import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final isOromo = lang == 'om';
    final isAmharic = lang == 'am';

    final title = isOromo
        ? 'Imaammata Dhuunfaa & Waadaawwan'
        : isAmharic
            ? 'የግላዊነት ፖሊሲ እና ውሎች'
            : 'Privacy & Terms';

    final privacyTitle = isOromo
        ? 'Imaammata Dhuunfaa'
        : isAmharic
            ? 'የግላዊነት ፖሊሲ'
            : 'Privacy Policy';

    final updated = isOromo
        ? 'Haaromsi dhumataa: Hagayya 2026'
        : isAmharic
            ? 'የመጨረሻ ማሻሻያ፡ ነሐሴ 2026'
            : 'Last updated: August 2026';

    final privacyBody = isOromo
        ? 'Tajaajilli Balerra Delivery iccitii fi odeeffannoo dhuunfaa keessaniif iddoo guddaa kenna. Imaammatni dhuunfaa kun odeeffannoo keessan akkamitti akka walitti qabnu, itti fayyadamnu fi eegnu ibsa.\n\n'
            '1. Odeeffannoo Nuti Walitti Qabnu:\n'
            '• Odeeffannoo Herregaa: Maqaa guutuu, lakkoofsa bilbilaa, imeelii filatamaa.\n'
            '• Bakka fi Teessoo: Bakka fudhatamaa fi geessituu, qabxiilee GPS hordoffiif oolan.\n'
            '• Bal\'ina Ergaa: Bilbila nama ergaan dhaquufii, akaakuu meeshaa fi qajeelfamoota addaa.\n\n'
            '2. Akkaataa Nuti Itti Fayyadamnu:\n'
            '• Gaaffii ergaa keessanii qindeessuu, erguu fi hordofuuf.\n'
            '• Eenyummaa fi nageenya herrega keessanii mirkaneessuuf.\n'
            '• Haala ramaddii mootoraa fi dhiyeessaa ergaa beeksisuuf.\n\n'
            '3. Nageenya:\n'
            'Odeeffannoo keessan eeguuf mala teeknoolojii nageenyaa ammayyaa (JWT, HTTPS, fi koodii iccitii) fayyadamna.'
        : isAmharic
            ? 'ባሌራ ዴሊቨሪ ለግል መረጃዎ ከፍተኛ ጥበቃ ያደርጋል። ይህ የግላዊነት ፖሊሲ የእርስዎን መረጃ እንዴት እንደምንሰበስብ፣ እንደምንጠቀም እና እንደምንጠብቅ ያብራራል።\n\n'
                '1. የምንሰበስበው መረጃ፡\n'
                '• የመለያ መረጃ፡ ሙሉ ስም፣ ስልክ ቁጥር፣ አማራጭ ኢሜይል አድራሻ።\n'
                '• የአካባቢ መረጃ፡ የመነሻ እና መድረሻ አድራሻ፣ ለትክክለኛ ክትትል የGPS መጋጠሚያዎች።\n'
                '• የማድረሻ ዝርዝሮች፡ የተቀባይ ስልክ፣ የእቃው አይነት እና ልዩ መመሪያዎች።\n\n'
                '2. መረጃውን የምንጠቀምበት መንገድ፡\n'
                '• የማድረሻ ጥያቄዎችን ለማስኬድ፣ ለመመደብ እና ለመከታተል።\n'
                '• የመለያዎን ደህንነት እና ማረጋገጫ ለመጠበቅ።\n'
                '• የሹፌር ምደባ እና የማድረሻ ሁኔታ ማሳወቂያዎችን ለመላክ።\n\n'
                '3. ደህንነት፡\n'
                'ሁሉንም የደንበኛ እና የአሰራር መረጃዎች ለመጠበቅ ደረጃቸውን የጠበቁ የደህንነት ቴክኖሎጂዎችን (JWT, HTTPS, የተመሰጠሩ የይለፍ ቃላት) እንጠቀማለን።'
            : 'Balerra Delivery values your privacy and is committed to protecting your personal information. This Privacy Policy explains how we collect, use, and protect your information when you use our Customer Mobile Application.\n\n'
                '1. Information We Collect:\n'
                '• Account Information: Full name, phone number, optional email address.\n'
                '• Location Data: Pickup and destination addresses, GPS coordinates for accurate dispatch and tracking.\n'
                '• Delivery Details: Receiver contact info, package categories, and handling instructions.\n\n'
                '2. How We Use Information:\n'
                '• To process, dispatch, and track your delivery requests.\n'
                '• To authenticate users and maintain account security.\n'
                '• To send critical updates regarding rider assignment and delivery status.\n\n'
                '3. Security:\n'
                'We employ industry-standard encryption techniques (JWT, HTTPS, hashed passwords) to protect all customer and operational data.';

    final termsTitle = isOromo
        ? 'Waliigaltee Tajaajilaa'
        : isAmharic
            ? 'የአገልግሎት ውሎች'
            : 'Terms of Service';

    final termsBody = isOromo
        ? 'Appilikeeshinii Balerra Delivery yommuu fayyadamtan, meeshaalee seeraan dhorkaman, wantoota sammuu hadoochan ykn wantoota miidhaa geessisan dhiyeessuu dhiisuuf walii galtu. Ergaan hundi xumuramuuf koodii OTP mirkaneessuu barbaada.'
        : isAmharic
            ? 'የባሌራ ዴሊቨሪ መተግበሪያን ሲጠቀሙ የተከለከሉ እቃዎችን፣ አደገኛ ቁሳቁሶችን ወይም ህገወጥ ነገሮችን ላለመላክ ተስማምተዋል። እቃው ከመረከቡ በፊት ሁሉም ማድረሻዎች በOTP ማረጋገጫ መጠናቀቅ አለባቸው።'
            : 'By using the Balerra Delivery app, you agree not to submit prohibited items, illegal substances, or hazardous materials. All deliveries require an OTP verification before handover completion.';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              privacyTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              updated,
              style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
            ),
            const SizedBox(height: 16),
            Text(
              privacyBody,
              style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 24),
            Text(
              termsTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Text(
              termsBody,
              style: const TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
