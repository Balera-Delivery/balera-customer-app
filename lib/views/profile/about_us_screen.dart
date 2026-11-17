import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/legal/legal_content.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/balera_logo.dart';
import 'legal_document_screen.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          l10n.aboutUs,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),
              const BaleraLogo(size: 150),
              const SizedBox(height: 24),
              const Text(
                'Balera Delivery Management Platform',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              const Text(
                'Version 1.0.0 (August 2026)',
                style: TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.aboutUsSub,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: const [
                    Text('From Bale. Delivered Smart.', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                    SizedBox(height: 4),
                    Text('Baale Irraa, Sirnaan Geessina.', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1E40AF))),
                    SizedBox(height: 4),
                    Text('ከባሌ፣ በዘመናዊ አሰራር እናደርሳለን።', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF0D9488))),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Legal links footer
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  TextButton(
                    onPressed: () => LegalDocumentScreen.open(context, LegalDocumentType.privacyPolicy),
                    child: Text(
                      l10n.privacyPolicy,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ),
                  const Text('·', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                  TextButton(
                    onPressed: () => LegalDocumentScreen.open(context, LegalDocumentType.termsOfService),
                    child: Text(
                      l10n.termsOfService,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '© ${LegalInfo.copyrightYear} ${LegalInfo.companyName}',
                style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
