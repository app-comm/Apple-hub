import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../state/theme_controller.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppleHubHeader(title: 'Profile', showBack: false, showCart: false),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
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
                      SizedBox(height: 4),
                      Text(AppInfo.ownerPhone,
                          style: TextStyle(
                              color: AppColors.grey, fontSize: 13)),
                      SizedBox(height: 4),
                      Text('Kampala, Uganda',
                          style: TextStyle(
                              color: AppColors.grey, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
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
              'Authorized Apple Reseller — Kampala'),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.blueSoft,
            child: Icon(icon, color: AppColors.blue, size: 20),
          ),
          title: Text(title,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          subtitle: Text(subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: AppColors.grey, fontSize: 12)),
          trailing: Icon(Icons.chevron_right, color: AppColors.grey),
          onTap: () {},
        ),
      ),
    );
  }
}
