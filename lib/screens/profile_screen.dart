import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants.dart';
import '../state/theme_controller.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppleHubHeader(title: 'Profile', showBack: false, showCart: false),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // Owner card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: [
                const OwnerAvatar(radius: 32),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppInfo.ownerName,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(AppInfo.ownerPhone,
                          style: TextStyle(
                              color: AppColors.grey, fontSize: 13)),
                      const SizedBox(height: 4),
                      Text('Kampala, Uganda',
                          style: TextStyle(
                              color: AppColors.grey, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Skills / Tech stack section (from your screenshot)
          Text(
            'Skills & Stack',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _SkillChip(
                label: 'Flutter',
                icon: Icons.flutter_dash, // closest built-in
                onTap: () => _openUrl('https://flutter.dev'),
              ),
              _SkillChip(
                label: 'Dart',
                icon: Icons.code,
                onTap: () => _openUrl('https://dart.dev'),
              ),
              const _SkillChip(label: 'UI/UX', icon: Icons.design_services),
              const _SkillChip(label: 'Local Storage', icon: Icons.storage),
              const _SkillChip(label: 'REST APIs', icon: Icons.api),
              const _SkillChip(label: 'Flutter Web', icon: Icons.web),
              const _SkillChip(label: 'Debugging', icon: Icons.bug_report),
              const _SkillChip(label: 'Clean Code', icon: Icons.cleaning_services),
            ],
          ),
          const SizedBox(height: 24),

          // Existing menu tiles
          _tile(context, Icons.location_on_outlined, 'Shipping Address',
              AppInfo.addressLine),
          _tile(context, Icons.receipt_long_outlined, 'My Orders',
              'Track deliveries & pickups'),
          _tile(context, Icons.favorite_border, 'Wishlist',
              'Saved Apple devices'),
          _tile(context, Icons.verified_user_outlined, 'AppleHub Rewards',
              'Authorized reseller perks'),
          _tile(context, Icons.help_outline, 'Help & Support',
              'WhatsApp ${AppInfo.ownerPhone}'),
          _tile(context, Icons.info_outline, 'About Apple Hub',
              'Authorized Ap
... 
