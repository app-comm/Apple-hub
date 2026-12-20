import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../state/cart.dart';
import '../state/theme_controller.dart';
import '../widgets/common.dart';

enum DeliveryMethod { expressCourier, acaciaMall }
enum PaymentOption { mobileMoney, card, applePay, cash }

/// Checkout screen with the Details -> Delivery -> Payment stepper.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _nameCtrl = TextEditingController(text: AppInfo.ownerName);
  final _phoneCtrl = TextEditingController(text: AppInfo.ownerPhone);
  final _addressCtrl =
      TextEditingController(text: 'Plot 14, Kololo Hill Drive, Kampala, Uganda');
  final _extraCtrl = TextEditingController(text: 'Apartment 4B, ring bell at gate');
  final _cityCtrl = TextEditingController(text: 'Kampala');
  final _momoCtrl = TextEditingController(text: AppInfo.ownerPhone);

  DeliveryMethod _delivery = DeliveryMethod.expressCourier;
  PaymentOption _payment = PaymentOption.mobileMoney;
  String _carrier = 'MTN';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _extraCtrl.dispose();
    _momoCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  void _placeOrder() {
    final cart = context.read<Cart>();
    final total = cart.total;
    cart.clear();
    final delivery = _delivery == DeliveryMethod.expressCourier
        ? 'Express \u2014 within 3 hours'
        : 'Pickup \u2014 AppleHub Acacia Mall';
    Navigator.of(context)
        .pushNamed('/success', arguments: {'total': total, 'delivery': delivery});
  }

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    final cart = context.watch<Cart>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppleHubHeader(title: 'Checkout', showBack: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          _securityBanner(),
          const SizedBox(height: 16),
          _stepper(),
          const SizedBox(height: 18),
          _section('Shipping Address', trailing: 'Change Address', onTapTrailing: () {}),
          _addressCard(),
          const SizedBox(height: 18),
          _section('Delivery Method', trailing: 'ALL ORDERS FREE'),
          _deliveryCard(),
          const SizedBox(height: 18),
          _section('Payment Method', trailing: 'UGANDA GATEWAY'),
          _paymentCards(),
          const SizedBox(height: 18),
          _orderSummary(cart),
          const SizedBox(height: 14),
          _guaranteeCard(),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: _placeOrder,
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue, padding: const EdgeInsets.symmetric(vertical: 16)),
            icon: const Icon(Icons.lock_outline, size: 18),
            label: Text('Place Order — ${formatUGX(cart.total)}',
                style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 10),
          Text(
            'By tapping Place Order, you agree to AppleHub Terms of Sale and Apple Warranty terms.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.grey, fontSize: 11, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _securityBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.greenSoft,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 11,
            backgroundColor: AppColors.green,
            child: Icon(Icons.check, size: 14, color: Colors.white),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text.rich(TextSpan(text: '256-BIT ENCRYPTED CHECKOUT',
                style: TextStyle(
                    color: AppColors.green,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                    letterSpacing: 0.4),
                children: [
                  TextSpan(text: '  •  Authorized Gateway',
                      style: TextStyle(
                          color: AppColors.grey,
                          fontWeight: FontWeight.w400)),
                ])),
          ),
        ],
      ),
    );
  }

  Widget _stepper() {
    Widget step(int n, String label, {required bool done, required bool active}) {
      return Column(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor:
                done || active ? AppColors.blue : AppColors.surfaceMuted,
            child: done
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : Text('$n',
                    style: TextStyle(
                        color: active ? Colors.white : AppColors.grey,
                        fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: TextStyle(
                  fontSize: 11,
                  color: active ? AppColors.blue : AppColors.grey,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w400)),
        ],
      );
    }

    Widget connector(bool blue) => Expanded(
          child: Container(
              height: 2,
              color: blue ? AppColors.blue : AppColors.cardBorder,
              margin: const EdgeInsets.only(bottom: 24)),
        );

    return Row(
      children: [
        step(1, 'Details', done: true, active: false),
        connector(true),
        step(2, 'Delivery', done: false, active: true),
        connector(false),
        step(3, 'Payment', done: false, active: false),
      ],
    );
  }

  Widget _section(String title,
      {String? trailing, VoidCallback? onTapTrailing}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w800)),
          ),
          if (trailing != null)
            GestureDetector(
              onTap: onTapTrailing,
              child: Text(trailing,
                  style: const TextStyle(
                      color: AppColors.blue, fontSize: 12)),
            ),
        ],
      ),
    );
  }

  Widget _card({required Widget child, bool selected = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: selected ? AppColors.blue : AppColors.cardBorder,
            width: selected ? 2 : 1),
      ),
      child: child,
    );
  }

  Widget _addressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone Number'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _addressCtrl,
            decoration: const InputDecoration(
                labelText: 'Address', prefixIcon: Icon(Icons.home_outlined)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _cityCtrl,
                  decoration:
                      const InputDecoration(labelText: 'City / Region'),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: TextField(
                  decoration: InputDecoration(
                      labelText: 'Building / Landmark'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _deliveryCard() {
    return Column(
      children: [
        GestureDetector(
          onTap: () => setState(() => _delivery = DeliveryMethod.expressCourier),
          child: _card(
            selected: _delivery == DeliveryMethod.expressCourier,
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: AppColors.blueSoft,
                  child: Icon(Icons.rocket_launch_outlined,
                      color: AppColors.blue, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Express Courier Dispatch',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 3),
                      Text('Today, direct within 2–3 hours',
                          style: TextStyle(
                              color: AppColors.grey, fontSize: 11)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _pill('Fastest', AppColors.greenSoft, AppColors.green),
                          const SizedBox(width: 6),
                          _pill('FREE', AppColors.greenSoft, AppColors.green),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                    _delivery == DeliveryMethod.expressCourier
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: _delivery == DeliveryMethod.expressCourier
                        ? AppColors.blue
                        : AppColors.grey),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () => setState(() => _delivery = DeliveryMethod.acaciaMall),
          child: _card(
            selected: _delivery == DeliveryMethod.acaciaMall,
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: AppColors.surfaceMuted,
                  child: Icon(Icons.storefront_outlined,
                      color: AppColors.grey, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('AppleHub Acacia Mall',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 3),
                      Text('Ready for pickup in 1 hour',
                          style: TextStyle(
                              color: AppColors.grey, fontSize: 11)),
                      const SizedBox(height: 6),
                      _pill('FREE', AppColors.greenSoft, AppColors.green),
                    ],
                  ),
                ),
                Icon(
                    _delivery == DeliveryMethod.acaciaMall
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: _delivery == DeliveryMethod.acaciaMall
                        ? AppColors.blue
                        : AppColors.grey),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _pill(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(text,
          style: TextStyle(
              color: fg, fontSize: 10, fontWeight: FontWeight.w700)),
    );
  }

  Widget _paymentCards() {
    return Column(
      children: [
        // Mobile money (expanded selected state)
        GestureDetector(
          onTap: () => setState(() => _payment = PaymentOption.mobileMoney),
          child: _card(
            selected: _payment == PaymentOption.mobileMoney,
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: const Color(0xFFFFF1E0),
                          borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.phone_iphone,
                          color: Color(0xFFEF8A1A), size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text('MTN / Airtel Mobile Money',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700, fontSize: 14)),
                              const SizedBox(width: 6),
                              _pill('Preferred', AppColors.blueSoft, AppColors.blue),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text('Instant MoMo Push to phone',
                              style: TextStyle(
                                  color: AppColors.grey, fontSize: 11)),
                        ],
                      ),
                    ),
                    Icon(
                        _payment == PaymentOption.mobileMoney
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: _payment == PaymentOption.mobileMoney
                            ? AppColors.blue
                            : AppColors.grey),
                  ],
                ),
                if (_payment == PaymentOption.mobileMoney) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text('Recipient Number',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600)),
                            ),
                            Row(
                              children: [
                                Container(
                                    width: 7,
                                    height: 7,
                                    decoration: const BoxDecoration(
                                        color: AppColors.green,
                                        shape: BoxShape.circle)),
                                const SizedBox(width: 5),
                                Text('SIM Active',
                                    style: TextStyle(
                                        fontSize: 11, color: AppColors.grey)),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.cardBorder),
                                ),
                                child: Text(_momoCtrl.text,
                                    style: const TextStyle(fontSize: 13)),
                              ),
                            ),
                            const SizedBox(width: 8),
                            TextButton(
                              onPressed: () {},
                              child: const Text('Edit',
                                  style: TextStyle(color: AppColors.blue)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _carrierChip('MTN'),
                            const SizedBox(width: 8),
                            _carrierChip('Airtel'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'A USSD PIN confirmation push prompt will be dispatched instantly upon tapping Place Order.',
                          style: TextStyle(fontSize: 10, height: 1.3, color: AppColors.textDark),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        _simplePaymentOption(
          PaymentOption.card,
          Icons.credit_card,
          Colors.blue,
          AppColors.blueSoft,
          'Credit / Debit Card',
          'Visa, Mastercard • 3D Secure',
        ),
        _simplePaymentOption(
          PaymentOption.applePay,
          Icons.phone_android,
          AppColors.textDark,
          AppColors.surfaceMuted,
          'Apple Pay',
          'Instant Touch ID / Face ID',
        ),
        _simplePaymentOption(
          PaymentOption.cash,
          Icons.receipt_long_outlined,
          AppColors.green,
          AppColors.greenSoft,
          'Cash on Delivery',
          'Pay upon arrival in Kampala only',
        ),
      ],
    );
  }

  Widget _carrierChip(String name) {
    final active = _carrier == name;
    return GestureDetector(
      onTap: () => setState(() => _carrier = name),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
        decoration: BoxDecoration(
          color: active ? AppColors.blue : AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(name,
            style: TextStyle(
                color: active ? Colors.white : AppColors.textDark,
                fontSize: 12,
                fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _simplePaymentOption(
    PaymentOption option,
    IconData icon,
    Color iconColor,
    Color iconBg,
    String title,
    String subtitle,
  ) {
    return GestureDetector(
      onTap: () => setState(() => _payment = option),
      child: _card(
        selected: _payment == option,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: iconBg, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 14)),
                  const SizedBox(height: 3),
                  Text(subtitle,
                      style:
                          TextStyle(color: AppColors.grey, fontSize: 11)),
                ],
              ),
            ),
            Icon(
                _payment == option
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: _payment == option ? AppColors.blue : AppColors.grey),
          ],
        ),
      ),
    );
  }

  Widget _orderSummary(Cart cart) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.shopping_basket_outlined,
                  color: AppColors.blue, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Order Summary',
                        style: TextStyle(fontWeight: FontWeight.w800)),
                    Text('${cart.itemCount} Items in Bag',
                        style: TextStyle(
                            color: AppColors.grey, fontSize: 11)),
                  ],
                ),
              ),
              Text(formatUGX(cart.subtotal),
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 12),
          for (final item in cart.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(item.product.asset,
                        width: 44, height: 44, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.product.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 13)),
                        Text('${item.finish} • ${item.storage}',
                            style: TextStyle(
                                color: AppColors.grey, fontSize: 11)),
                        Text('Qty: ${item.quantity} • Apple 1-Yr Official Warranty',
                            style: const TextStyle(
                                color: AppColors.green, fontSize: 10)),
                      ],
                    ),
                  ),
                  Text(formatUGX(item.lineTotal),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          Divider(color: AppColors.cardBorder),
          _sumRow('Hardware Subtotal', formatUGX(cart.subtotal)),
          _sumRow('Standard Courier Delivery (Kampala)', 'FREE',
              color: AppColors.green),
          _sumRow('VAT & Customs Cleared (Uganda)', 'Included'),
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

  Widget _sumRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: AppColors.grey, fontSize: 12)),
          Text(value,
              style: TextStyle(
                  color: color ?? AppColors.textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _guaranteeCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.greenSoft,
            child: Icon(Icons.verified_user, color: AppColors.green, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Authentic Apple Direct Guarantee',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                SizedBox(height: 3),
                Text(
                  '100% Genuine, Sealed Units with 1–Year Global AppleCare Coverage in Uganda.',
                  style: TextStyle(
                      color: AppColors.grey, fontSize: 11, height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
