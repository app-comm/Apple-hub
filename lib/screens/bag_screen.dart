import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../state/cart.dart';
import '../state/theme_controller.dart';
import '../widgets/common.dart';

class BagScreen extends StatelessWidget {
  const BagScreen({super.key});

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    final cart = context.watch<Cart>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppleHubHeader(title: 'My Bag', showBack: false),
      body: cart.items.isEmpty
          ? _empty(context)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                ...cart.items.map((item) => _bagRow(context, cart, item)),
                const SizedBox(height: 18),
                _summary(context, cart),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed('/checkout'),
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                  icon: const Icon(Icons.lock_outline, size: 18),
                  label: Text('Checkout — ${formatUGX(cart.total)}',
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
    );
  }

  Widget _empty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 64, color: AppColors.grey),
          const SizedBox(height: 12),
          const Text('Your bag is empty',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 6),
          Text('Explore the latest Apple gear.',
              style: TextStyle(color: AppColors.grey, fontSize: 13)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.of(context)
                .pushNamedAndRemoveUntil('/', (route) => false),
            child: const Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }

  Widget _bagRow(BuildContext context, Cart cart, CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(item.product.asset,
                width: 74, height: 74, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 2),
                Text('${item.finish} • ${item.storage}',
                    style: TextStyle(color: AppColors.grey, fontSize: 12)),
                const SizedBox(height: 8),
                QtyStepper(
                  value: item.quantity,
                  onChanged: (v) => cart.changeQuantity(item.id, v - item.quantity),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(formatUGX(item.lineTotal),
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, fontSize: 13)),
              TextButton(
                onPressed: () => cart.remove(item.id),
                child: Text('Remove',
                    style: TextStyle(fontSize: 12, color: AppColors.grey)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summary(BuildContext context, Cart cart) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          _row('Hardware Subtotal', formatUGX(cart.subtotal)),
          _row('Standard Courier Delivery (Kampala)', 'FREE',
              valueColor: AppColors.green),
          _row('VAT & Customs Cleared (Uganda)', 'Included'),
          Divider(color: AppColors.cardBorder),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Payable',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
              Text(formatUGX(cart.total),
                  style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: AppColors.blue)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,           style: TextStyle(color: AppColors.grey, fontSize: 13)),
          Text(value,
              style: TextStyle(
                  color: valueColor ?? AppColors.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
