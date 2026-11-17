import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/real_google_map_view.dart';
import '../../providers/delivery_provider.dart';
import '../../providers/location_provider.dart';

class DestinationLocationScreen extends StatefulWidget {
  const DestinationLocationScreen({super.key});

  @override
  State<DestinationLocationScreen> createState() => _DestinationLocationScreenState();
}

class _DestinationLocationScreenState extends State<DestinationLocationScreen> {
  late TextEditingController _searchController;
  String _selectedAddress = '';

  @override
  void initState() {
    super.initState();
    final current = context.read<DeliveryProvider>().draftDestination ?? '';
    _selectedAddress = current;
    _searchController = TextEditingController(text: current);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _useCurrentLocation() async {
    final locProvider = context.read<LocationProvider>();
    final unavailableMessage = context.l10n.t('gpsUnavailable');
    await locProvider.fetchCurrentLocation();
    if (!mounted) return;
    if (locProvider.currentAddress != null) {
      setState(() {
        _selectedAddress = locProvider.currentAddress!;
        _searchController.text = _selectedAddress;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(unavailableMessage)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.destinationLocation,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.t('selectDestinationLocation'),
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    onChanged: (val) {
                      setState(() {
                        _selectedAddress = val;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: l10n.t('searchLocation'),
                      prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _useCurrentLocation,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.my_location, color: AppColors.primary, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          l10n.t('useCurrentGps'),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Map Area (Screen 07)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: RealGoogleMapView(
                  destinationAddress: _selectedAddress,
                  isPicker: true,
                  onLocationPicked: (pos) {
                    setState(() {
                      _selectedAddress = 'Location (${pos.latitude.toStringAsFixed(5)}, ${pos.longitude.toStringAsFixed(5)})';
                      _searchController.text = _selectedAddress;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Bottom Address Confirmation Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Text(
                      _selectedAddress.isNotEmpty ? _selectedAddress : l10n.t('selectDestinationLocation'),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: _selectedAddress.isNotEmpty ? FontWeight.w600 : FontWeight.w400,
                        color: _selectedAddress.isNotEmpty ? AppColors.textPrimary : AppColors.textMuted,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    text: l10n.confirm,
                    onPressed: () {
                      if (_selectedAddress.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.t('destinationRequired')),
                            backgroundColor: AppColors.error,
                          ),
                        );
                        return;
                      }
                      context.read<DeliveryProvider>().setDraftDetails(destination: _selectedAddress.trim());
                      Navigator.pop(context, _selectedAddress.trim());
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
