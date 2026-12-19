import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../data/catalog.dart';
import '../models/product.dart';
import '../state/cart.dart';
import '../widgets/common.dart';

/// Product details screen matching the "Details.png" design.
class DetailsScreen extends StatefulWidget {
  final String productId;

  const DetailsScreen({super.key, required this.productId});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int _imageIndex = 0;
  int _finishIndex = 0;
  int _storageIndex = 0;
  int _quantity = 1;
  bool _appleCare = false;

  Product get product => Catalog.byId(widget.productId);

  int get unitPrice => product.storages[_storageIndex].price;
  int get appleCarePrice => 850000;
  int get total => unitPrice * _quantity + (_appleCare ? appleCarePrice * _quantity : 0);

  void _add(int quantity, {required bool buyNow}) {
    final cart = context.read<Cart>();
    cart.add(product,
        finish: product.finishes[_finishIndex].name,
        storage: _appleCare
            ? '${product.storages[_storageIndex].label} + AppleCare+'
            : product.storages[_storageIndex].label,
        unitPrice: unitPrice + (_appleCare ? appleCarePrice : 0),
        quantity: quantity);
    if (buyNow) {
      Navigator.of(context).pushNamed('/checkout');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          content: Text('${product.name} added to your bag'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppleHubHeader(title: 'Product Details', showBack: true),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        children: [
          _breadcrumbs(),
          const SizedBox(height: 12),
          _imageCarousel(),
          const SizedBox(height: 14),
          _stockBadge(),
          const SizedBox(height: 12),
          _titleRatings(),
          const SizedBox(height: 14),
          _priceCard(),
          const SizedBox(height: 16),
          _finishSelector(),
          const SizedBox(height: 16),
          _storageSelector(),
          const SizedBox(height: 16),
          _appleCareCard(),
          const SizedBox(height: 18),
          _proHighlights(),
          const SizedBox(height: 16),
          _deliveryPickupCard(),
          const SizedBox(height: 14),
          _whatsInTheBox(),
        ],
      ),
      bottomNavigationBar: _bottomBar(),
    );
  }

  Widget _breadcrumbs() {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Store > ${product.category} > ${product.name}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.grey, fontSize: 12),
          ),
        ),
        _circleAction(Icons.favorite_border, () {}),
        const SizedBox(width: 8),
        _circleAction(Icons.ios_share, () {}),
      ],
    );
  }

  Widget _circleAction(IconData icon, VoidCallback onTap) {
    return Material(
      color: AppColors.softGrey,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 38, height: 38,
          child: Icon(icon, size: 18, color: AppColors.textDark),
        ),
      ),
    );
  }

  Widget _imageCarousel() {
    return Column(
      children: [
        Container(
          height: 280,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: PageView.builder(
                    itemCount: 4,
                    onPageChanged: (i) => setState(() => _imageIndex = i),
                    itemBuilder: (_, i) => Image.asset(product.asset,
                        fit: BoxFit.contain),
                  ),
                ),
              ),
              Positioned(
                left: 16, bottom: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    product.finishes[_finishIndex].name.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                        color: AppColors.textDark),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (i) {
            final active = i == _imageIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 22 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: active ? AppColors.blue : AppColors.softGrey,
                borderRadius: BorderRadius.circular(8),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _stockBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.greenSoft,
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Text(
        '• AUTHORIZED RESELLER • IN STOCK (KAMPALA HUB) •',
        textAlign: TextAlign.center,
        style: TextStyle(
            color: Color(0xFF1B5E20),
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4),
      ),
    );
  }

  Widget _titleRatings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.name,
            style: const TextStyle(
                fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textDark)),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.star, color: AppColors.orange, size: 18),
            const SizedBox(width: 4),
            Text('${product.rating}',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            const SizedBox(width: 6),
            const Text('•',
                style: TextStyle(color: AppColors.grey, fontSize: 12)),
            const SizedBox(width: 6),
            Text('${product.reviews} verified reviews',
                style: const TextStyle(
                    color: AppColors.grey, fontSize: 13, decoration: TextDecoration.underline)),
            const SizedBox(width: 6),
            const Text('•',
                style: TextStyle(color: AppColors.grey, fontSize: 12)),
            const SizedBox(width: 6),
            const Text('98% recommended',
                style: TextStyle(color: AppColors.green, fontSize: 13)),
          ],
        ),
      ],
    );
  }

  Widget _priceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('TOTAL PRICE (INCL. VAT)',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.grey,
                        letterSpacing: 0.6)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Official Warranty',
                    style: TextStyle(
                        color: AppColors.blue,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(formatUGX(unitPrice),
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textDark)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.blueSoft,
                  child: Icon(Icons.account_balance,
                      size: 18, color: AppColors.blue),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: 'Flexible Monthly Financing\n',
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppColors.textDark),
                      children: [
                        TextSpan(
                            text:
                                'Or UGX ${(unitPrice / 12).round() ~/ 1000},000/mo for 12 mos with Stanbic or ABSA',
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.grey)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _finishSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Finish',
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w700)),
            Text(product.finishes[_finishIndex].name,
                style: const TextStyle(color: AppColors.grey, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 76,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: product.finishes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              final f = product.finishes[i];
              final selected = i == _finishIndex;
              return GestureDetector(
                onTap: () => setState(() => _finishIndex = i),
                child: Container(
                  width: 72,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: selected ? AppColors.blue : AppColors.cardBorder,
                        width: selected ? 2 : 1),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: f.swatch,
                      ),
                      const SizedBox(height: 6),
                      Text(f.name.split(' ').first,
                          style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _storageSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Storage Capacity',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            Text('Compare sizes',
                style: TextStyle(color: AppColors.blue, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (var i = 0; i < product.storages.length; i++) ...[
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _storageIndex = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: i == _storageIndex
                              ? AppColors.blue
                              : AppColors.cardBorder,
                          width: i == _storageIndex ? 2 : 1),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(product.storages[i].label,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700, fontSize: 14)),
                            if (i == _storageIndex) ...[
                              const SizedBox(width: 6),
                              const Icon(Icons.check_circle,
                                  color: AppColors.blue, size: 16),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                            'UGX ${(product.storages[i].price / 1000000).toStringAsFixed(2)}M',
                            style: const TextStyle(
                                color: AppColors.grey, fontSize: 11)),
                      ],
                    ),
                  ),
                ),
              ),
              if (i < product.storages.length - 1) const SizedBox(width: 10),
            ],
          ],
        ),
      ],
    );
  }

  Widget _appleCareCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
                color: AppColors.redSoft, shape: BoxShape.circle),
            child: const Icon(Icons.health_and_safety_outlined,
                color: Color(0xFFE53935), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Expanded(
                      child: Text('AppleCare+ for iPhone',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    ),
                    Text('2 Years',
                        style: TextStyle(color: AppColors.grey, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Unlimited accidental damage protection, express replacement, and 24/7 priority Apple tech support.',
                  style: TextStyle(
                      fontSize: 11, color: AppColors.grey, height: 1.35),
                ),
                const SizedBox(height: 6),
                Text('+ ${formatUGX(appleCarePrice)}',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          Checkbox(
            value: _appleCare,
            activeColor: AppColors.blue,
            onChanged: (v) => setState(() => _appleCare = v ?? false),
          ),
        ],
      ),
    );
  }

  Widget _proHighlights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Pro Highlights',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            Text('Full Specs',
                style: TextStyle(color: AppColors.blue, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.6,
          children: product.highlights
              .map((h) => Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: h.tint,
                          child: Icon(h.icon, size: 16, color: AppColors.textDark),
                        ),
                        const SizedBox(height: 8),
                        Text(h.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 13)),
                        const SizedBox(height: 2),
                        Expanded(
                          child: Text(h.subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 10,
                                  color: AppColors.grey,
                                  height: 1.3)),
                        ),
                      ],
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _deliveryPickupCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppColors.greenSoft,
              child: Icon(Icons.local_shipping_outlined,
                  color: AppColors.green, size: 20),
            ),
            title: Row(
              children: [
                const Expanded(
                  child: Text('Free Express Delivery',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: AppColors.greenSoft,
                      borderRadius: BorderRadius.circular(20)),
                  child: const Text('Kampala',
                      style: TextStyle(
                          color: AppColors.green,
                          fontSize: 10,
                          fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            subtitle: const Text(
                'Delivered directly to your door within 3 hours. Same-day dispatch.',
                style: TextStyle(fontSize: 11, height: 1.3)),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: AppColors.blueSoft,
              child: Icon(Icons.storefront_outlined,
                  color: AppColors.blue, size: 20),
            ),
            title: const Text('Store Pickup Available Today',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            subtitle: const Text(
                'Ready in 1 hour at Acacia Mall (Kisementi) or Garden City Mall.',
                style: TextStyle(fontSize: 11, height: 1.3)),
          ),
        ],
      ),
    );
  }

  Widget _whatsInTheBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F5F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.inventory_2_outlined, size: 20, color: AppColors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "What's in the Box: ${product.name}, USB-C Braided Cable (1m)",
              maxLines: 2,
              style: const TextStyle(fontSize: 12, color: AppColors.textDark),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, color: AppColors.grey),
        ],
      ),
    );
  }

  Widget _bottomBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Row(
        children: [
          QtyStepper(value: _quantity, onChanged: (v) => setState(() => _quantity = v.clamp(1, 10))),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _add(_quantity, buyNow: false),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.textDark, width: 1.2),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.shopping_bag_outlined,
                  size: 18, color: AppColors.textDark),
              label: const Text('Add to Bag',
                  style: TextStyle(
                      color: AppColors.textDark, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _add(_quantity, buyNow: true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF006FFF),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.bolt, size: 18, color: Colors.white),
              label: const Text('Buy Now',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}
