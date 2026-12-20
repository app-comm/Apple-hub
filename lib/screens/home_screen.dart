import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../data/catalog.dart';
import '../models/product.dart';
import '../widgets/common.dart';
import '../widgets/product_card.dart';
import '../state/theme_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<Product> get _filteredProducts {
    var list = Catalog.byCategory(_selectedCategory);
    if (_searchQuery.trim().isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.category.toLowerCase().contains(q) ||
              p.tagline.toLowerCase().contains(q))
          .toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                children: [
                  _SearchBar(
                    onChanged: (value) => setState(() => _searchQuery = value),
                    onSearchTap: () {
                      // Lens / search icon just focuses the field (already handled by TextField)
                    },
                  ),
                  const SizedBox(height: 16),
                  if (_searchQuery.isEmpty) ...[
                    const _HeroBanner(),
                    const SizedBox(height: 20),
                  ],
                  _CategoryChips(
                    selected: _selectedCategory,
                    onSelected: (c) => setState(() => _selectedCategory = c),
                  ),
                  const SizedBox(height: 18),
                  if (_searchQuery.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        '${_filteredProducts.length} result${_filteredProducts.length == 1 ? '' : 's'} for “$_searchQuery”',
                        style: TextStyle(
                          color: AppColors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  _ProductGrid(products: _filteredProducts),
                  if (_searchQuery.isEmpty) ...[
                    const SizedBox(height: 24),
                    const _FeaturedSection(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: Row(
        children: [
          const AppleLogo(size: 26),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('AppleHub',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark)),
                Text(AppInfo.storeTag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 8,
                        letterSpacing: 1.4,
                        color: AppColors.grey)),
              ],
            ),
          ),
... 
