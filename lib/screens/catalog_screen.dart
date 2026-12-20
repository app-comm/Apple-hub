import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../data/catalog.dart';
import '../models/product.dart';
import '../state/theme_controller.dart';
import '../widgets/common.dart';
import '../widgets/product_card.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String selected = 'All';
  final searchCtrl = TextEditingController();
  List<String> _results = [];

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  void _search(String q) {
    setState(() {
      _results = Catalog.all
          .where((p) => p.name.toLowerCase().contains(q.toLowerCase()))
          .map((p) => p.id)
          .toList();
    });
  }

  List<Product> get _visible {
    final byCat = Catalog.byCategory(selected);
    if (searchCtrl.text.isEmpty) return byCat;
    return byCat
        .where((p) => _results.contains(p.id))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    final products = _visible;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppleHubHeader(title: 'Explore', showBack: false),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          TextField(
            controller: searchCtrl,
            onChanged: _search,
            decoration: const InputDecoration(
                hintText: 'Search iPhone, Mac, iPad, Watch, ...',
                prefixIcon: Icon(Icons.search)),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: Catalog.categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final c = Catalog.categories[i];
                final active = c == selected;
                return GestureDetector(
                  onTap: () => setState(() => selected = c),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: active ? AppColors.blue : AppColors.surface,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                          color: active ? AppColors.blue : AppColors.cardBorder),
                    ),
                    alignment: Alignment.center,
                    child: Text(c,
                        style: TextStyle(
                            color:
                                active ? Colors.white : AppColors.textDark,
                            fontWeight: FontWeight.w600,
                            fontSize: 13)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, i) => ProductCard(
              product: products[i],
              onTap: () => Navigator.of(context)
                  .pushNamed('/details/${products[i].id}'),
            ),
          ),
        ],
      ),
    );
  }
}
