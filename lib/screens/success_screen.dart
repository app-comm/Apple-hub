import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../state/theme_controller.dart';
import '../widgets/common.dart';

class SuccessScreen extends StatelessWidget {
  final int total;
  final String delivery;

  const SuccessScreen({
    super.key,
    required this.total,
    this.delivery = 'Express \u2014 within 3 hours',
  });

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    final orderNo =
        'AH-${DateTime.now().millisecondsSinceEpoch.toString().substring(5, 12)}';
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 46,
                backgroundColor: AppColors.greenSoft,
                child: Icon(Icons.check_rounded,
                    size: 54, color: AppColors.green),
              ),
              const SizedBox(height: 22),
              const Text('Order Placed Successfully!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                'Thank you ${AppInfo.ownerName}. Your AppleHub order is confirmed and our Kampala hub is preparing it now.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.grey, fontSize: 13, height: 1.5),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  children: [
                    _row('Order Number', orderNo),
                    _row('Total Paid', formatUGX(total)),
                    _row('Delivery', delivery),
                    _row('Support', AppInfo.ownerPhone),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              ElevatedButton(
                onPressed: () => Navigator.of(context)
                    .popUntil((route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Continue Shopping',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(color: AppColors.grey, fontSize: 13)),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 13)),
        ],
      ),
    );
  }
}
