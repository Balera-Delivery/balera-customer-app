import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../providers/auth_provider.dart';
import '../splash/splash_screen.dart';

/// Permanent account deletion (Google Play requirement).
/// Explains what is removed and what is kept, and asks for the password to confirm.
class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isDeleting = false;
  String? _error;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = context.l10n;

    // Final "are you sure?" step: deletion cannot be undone.
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(l10n.t('deleteAccountConfirmTitle'),
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
        content: Text(l10n.t('deleteAccountConfirmMessage')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel, style: const TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.t('deleteAccountButton')),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _isDeleting = true;
      _error = null;
    });

    final auth = context.read<AuthProvider>();
    final ok = await auth.deleteAccount(_passwordController.text);
    if (!mounted) return;

    if (!ok) {
      setState(() {
        _isDeleting = false;
        _error = auth.errorMessage;
      });
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SplashScreen()),
      (route) => false,
    );
    messenger.showSnackBar(SnackBar(content: Text(l10n.t('deleteAccountDone'))));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(l10n.t('deleteAccount'), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.warning_amber_rounded, color: Color(0xFFDC2626), size: 28),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.t('deleteAccountTitle'),
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.t('deleteAccountIntro'),
                  style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 18),
                _InfoCard(
                  color: const Color(0xFFFEF2F2),
                  border: const Color(0xFFFECACA),
                  icon: Icons.delete_outline_rounded,
                  iconColor: const Color(0xFFDC2626),
                  title: l10n.t('deleteAccountRemovedTitle'),
                  body: l10n.t('deleteAccountRemovedBody'),
                ),
                const SizedBox(height: 10),
                _InfoCard(
                  color: const Color(0xFFF8FAFC),
                  border: const Color(0xFFE2E8F0),
                  icon: Icons.receipt_long_outlined,
                  iconColor: AppColors.textSecondary,
                  title: l10n.t('deleteAccountKeptTitle'),
                  body: l10n.t('deleteAccountKeptBody'),
                ),
                const SizedBox(height: 22),
                CustomTextField(
                  label: l10n.t('deleteAccountPasswordLabel'),
                  hint: l10n.enterPassword,
                  controller: _passwordController,
                  isPassword: true,
                  validator: (v) => (v == null || v.isEmpty) ? l10n.t('deleteAccountPasswordRequired') : null,
                ),
                if (_error != null) ...[
                  const SizedBox(height: 10),
                  Text(_error!, style: const TextStyle(fontSize: 12.5, color: AppColors.error, fontWeight: FontWeight.w600)),
                ],
                const SizedBox(height: 22),
                CustomButton(
                  text: l10n.t('deleteAccountButton'),
                  type: ButtonType.danger,
                  isLoading: _isDeleting,
                  onPressed: _isDeleting ? null : _delete,
                ),
                const SizedBox(height: 10),
                CustomButton(
                  text: l10n.cancel,
                  type: ButtonType.outlined,
                  onPressed: _isDeleting ? null : () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final Color color;
  final Color border;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;

  const _InfoCard({
    required this.color,
    required this.border,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.45)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
