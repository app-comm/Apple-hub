import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../data/catalog.dart';
import '../widgets/common.dart';
import '../widgets/product_card.dart';
import '../state/theme_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                  _SearchBar(),
                  SizedBox(height: 16),
                  _HeroBanner(),
                  SizedBox(height: 20),
                  _CategoryChips(),
                  SizedBox(height: 18),
                  _FeaturedSection(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomNav(),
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
          HeaderIconButton(Icons.search),
          const ThemeToggleButton(),
          const OwnerAvatar(radius: 19),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.cardBorder),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          Icon(Icons.search, color: AppColors.grey),
          SizedBox(width: 10),
          Expanded(
            child: Text('Search iPhone, Mac, iPad, Watch, ...',
                style: TextStyle(color: AppColors.grey, fontSize: 14)),
          ),
          Icon(Icons.mic_none, color: AppColors.grey, size: 20),
          SizedBox(width: 12),
          Icon(Icons.tune, color: AppColors.grey, size: 20),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    final hero = Catalog.byId('iphone16pro');
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed('/details/${hero.id}'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1C2A3A), Color(0xFF2D3F50)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      color: const Color(0xFF34C759),
                      borderRadius: BorderRadius.circular(30)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified_user, size: 12, color: Colors.white),
                      SizedBox(width: 4),
                      Text('TITANIUM GRADE 5',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                const Text('APPLE INTELLIGENCE',
                    style: TextStyle(
                        color: Color(0xFF7EC8FF),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2)),
              ],
            ),
            const SizedBox(height: 12),
            const Text('iPhone 16 Pro',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text(
              'Hello, Apple Intelligence. Crafted in lustrous Desert and Natural Titanium.',
              style: TextStyle(color: Color(0xFFB9C4D0), fontSize: 12, height: 1.4),
            ),
            const SizedBox(height: 10),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: 180,
                  width: 220,
                  child: Image.asset(hero.asset, fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Text('From  ',
                    style: TextStyle(color: Color(0xFFB9C4D0), fontSize: 13)),
                Text(formatUGX(hero.basePrice),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/details/${hero.id}'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blueBright, elevation: 0),
                    icon: const Icon(Icons.arrow_forward, size: 16),
                    label: const Text('Order Now',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white12,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Learn More',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChips extends StatefulWidget {
  const _CategoryChips();

  @override
  State<_CategoryChips> createState() => _CategoryChipsState();
}

class _CategoryChipsState extends State<_CategoryChips> {
  String selected = 'All';

  static const _icons = <String, IconData>{
    'All': Icons.star_border,
    'iPhone': Icons.smartphone,
    'Mac': Icons.laptop_mac,
    'iPad': Icons.tablet_mac,
    'Watch': Icons.watch,
    'Audio': Icons.headphones,
  };

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_icons[c],
                          size: 16,
                          color: active ? Colors.white : AppColors.grey),
                      const SizedBox(width: 6),
                      Text(c,
                          style: TextStyle(
                              color: active ? Colors.white : AppColors.textDark,
                              fontWeight: FontWeight.w600,
                              fontSize: 13)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Builder(builder: (context) {
          final products = Catalog.byCategory(selected);
          return GridView.builder(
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
          );
        }),
      ],
    );
  }
}

class _FeaturedSection extends StatelessWidget {
  const _FeaturedSection();

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Featured for You',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark)),
            Text('See All',
                style: TextStyle(color: AppColors.blue, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 250,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: Catalog.all.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, i) {
              final p = Catalog.all[i];
              return SizedBox(
                width: 170,
                child: ProductCard(
                  product: p,
                  onTap: () => Navigator.of(context).pushNamed('/details/${p.id}'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.blue,
      unselectedItemColor: AppColors.grey,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      backgroundColor: AppColors.surface,
      showUnselectedLabels: true,
      currentIndex: 0,
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined), label: 'Explore'),
        BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined), label: 'Bag'),
        BottomNavigationBarItem(
            icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
      onTap: (i) {
        switch (i) {
          case 0:
            break;
          case 1:
            Navigator.of(context).pushNamed('/catalog');
            break;
          case 2:
            Navigator.of(context).pushNamed('/bag');
            break;
          case 3:
            Navigator.of(context).pushNamed('/profile');
            break;
        }
      },
    );
  }
}
