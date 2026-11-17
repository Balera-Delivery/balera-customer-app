import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/legal/legal_content.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/balera_logo.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/language_selector_sheet.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../main/main_navigation_screen.dart';
import '../profile/legal_document_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.register(
      fullName: _fullNameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      password: _passwordController.text,
    );

    if (mounted) {
      if (success) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? context.l10n.t('registrationFailed')),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFD),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          InkWell(
            onTap: () => LanguageSelectorSheet.show(context),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.language_rounded, size: 16, color: AppColors.primary),
                  const SizedBox(width: 5),
                  Text(
                    context.watch<LanguageProvider>().currentLanguageShortCode,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 6),

                // Top Balera Logo with Soft Ambient Halo
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.18),
                        blurRadius: 28,
                        spreadRadius: 2,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const BaleraLogo(size: 88),
                ),

                const SizedBox(height: 22),

                // Elevated Main Card Container
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 26.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0038A8).withValues(alpha: 0.08),
                        blurRadius: 28,
                        offset: const Offset(0, 10),
                      ),
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Card Header
                      Center(
                        child: Column(
                          children: [
                            Text(
                              context.l10n.createAccount,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textPrimary,
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.l10n.registerSubtitle,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Full Name
                      CustomTextField(
                        label: context.l10n.fullName,
                        hint: context.l10n.enterFullName,
                        controller: _fullNameController,
                        validator: (val) => Validators.required(val, message: context.l10n.t('fullNameRequired')),
                      ),

                      const SizedBox(height: 16),

                      // Phone Number
                      CustomTextField(
                        label: context.l10n.phoneNumber,
                        hint: context.l10n.enterPhoneNumber,
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        validator: Validators.phone,
                      ),

                      const SizedBox(height: 16),

                      // Password
                      CustomTextField(
                        label: context.l10n.password,
                        hint: context.l10n.enterPassword,
                        controller: _passwordController,
                        isPassword: true,
                        validator: Validators.password,
                      ),

                      const SizedBox(height: 16),

                      // Confirm Password
                      CustomTextField(
                        label: context.l10n.confirmPassword,
                        hint: context.l10n.confirmPassword,
                        controller: _confirmPasswordController,
                        isPassword: true,
                        validator: (val) => Validators.confirmPassword(val, _passwordController.text),
                      ),

                      const SizedBox(height: 24),

                      // Create Account Button
                      CustomButton(
                        text: context.l10n.createAccount,
                        isLoading: authProvider.status == AuthStatus.loading,
                        onPressed: _handleRegister,
                      ),

                      const SizedBox(height: 14),

                      // Legal consent: "By creating an account, you agree to our Terms of Service and Privacy Policy"
                      _buildLegalConsent(context),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Bottom Login Link Card Pill
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '${context.l10n.alreadyHaveAccount} ',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Text(
                          context.l10n.login,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLegalConsent(BuildContext context) {
    const baseStyle = TextStyle(
      fontSize: 12.5,
      color: AppColors.textSecondary,
      height: 1.5,
    );
    const linkStyle = TextStyle(
      fontSize: 12.5,
      color: AppColors.primary,
      fontWeight: FontWeight.w700,
      height: 1.5,
    );

    Widget link(String text, LegalDocumentType type) {
      return InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: () => LegalDocumentScreen.open(context, type),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Text(text, style: linkStyle),
        ),
      );
    }

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        Text(context.l10n.t('legalConsentPrefix'), style: baseStyle, textAlign: TextAlign.center),
        link(context.l10n.termsOfService, LegalDocumentType.termsOfService),
        Text(context.l10n.t('legalConsentAnd'), style: baseStyle),
        link(context.l10n.privacyPolicy, LegalDocumentType.privacyPolicy),
      ],
    );
  }
}
