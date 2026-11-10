import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/custom_button.dart';
import '../../providers/delivery_provider.dart';
import 'checkout_screen.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deliveryProvider = context.watch<DeliveryProvider>();
    final pickup = (deliveryProvider.draftPickup != null && deliveryProvider.draftPickup!.isNotEmpty)
        ? deliveryProvider.draftPickup!
        : 'Not specified';
    final destination = (deliveryProvider.draftDestination != null && deliveryProvider.draftDestination!.isNotEmpty)
        ? deliveryProvider.draftDestination!
        : 'Not specified';
    final item = (deliveryProvider.draftItemDescription != null && deliveryProvider.draftItemDescription!.isNotEmpty)
        ? deliveryProvider.draftItemDescription!
        : 'Item';
    final instructions = (deliveryProvider.draftInstructions != null && deliveryProvider.draftInstructions!.isNotEmpty)
        ? deliveryProvider.draftInstructions!
        : 'None';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${context.l10n.confirm} ${context.l10n.deliveries}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.chooseServiceSub,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 20),

              _buildFieldBlock(context.l10n.pickupLocation, pickup),
              const SizedBox(height: 16),
              _buildFieldBlock(context.l10n.destinationLocation, destination),
              const SizedBox(height: 16),
              _buildFieldBlock(context.l10n.itemDescription, item),
              const SizedBox(height: 16),
              _buildFieldBlock(context.l10n.specialInstructions, instructions),

              const SizedBox(height: 32),

              // Go to Checkout Button
              CustomButton(
                text: context.l10n.continueText,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CheckoutScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),

              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    context.l10n.back,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldBlock(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
