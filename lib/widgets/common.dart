import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../state/cart.dart';
import '../state/theme_controller.dart';

/// Brand apple logo: green apple with a leaf.
class AppleLogo extends StatelessWidget {
  final double size;
  const AppleLogo({super.key, this.size = 22});

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.eco_rounded, size: size, color: const Color(0xFF34C759));
  }
}

/// Circular header icon button with the blue notification dot.
class HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final bool showDot;
  final VoidCallback? onTap;

  const HeaderIconButton(this.icon, {super.key, this.showDot = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(icon, color: AppColors.textDark, size: 24),
        ),
        if (showDot)
          const Positioned(
            right: 8,
            top: 8,
            child: CircleAvatar(radius: 4.5, backgroundColor: AppColors.blue),
          ),
      ],
    );
  }
}

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeController>().isDark;
    return IconButton(
      tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      onPressed: context.read<ThemeController>().toggle,
      style: IconButton.styleFrom(
        foregroundColor: AppColors.textDark,
        backgroundColor: AppColors.surface,
        side: BorderSide(color: AppColors.cardBorder),
        minimumSize: const Size(44, 44),
      ),
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
      ),
    );
  }
}

/// Blue initials avatar for the owner (Valentine Twesigye).
/// Tapping opens the Profile page.
class OwnerAvatar extends StatelessWidget {
  final double radius;
  final VoidCallback? onTap;

  const OwnerAvatar({super.key, this.radius = 18, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
          () {
            // Go to the Profile tab inside the bottom-nav shell
            Navigator.of(context).pushNamedAndRemoveUntil(
              '/profile',
              (route) => route.isFirst || route.settings.name == '/',
            );
          },
      child: CircleAvatar(
        radius: radius,
        backgroundColor: AppColors.blue,
        child: Text(
          AppInfo.ownerInitials,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: radius * 0.9,
          ),
        ),
      ),
    );
  }
}

/// Bag icon that shows a dot whenever the cart has items.
class CartIconWithBadge extends StatelessWidget {
  final VoidCallback? onTap;
  const CartIconWithBadge({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<Cart>().itemCount;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onTap,
          icon: Icon(Icons.shopping_bag_outlined,
              color: AppColors.textDark, size: 24),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 6,
            child: CircleAvatar(
              radius: 8,
              backgroundColor: AppColors.blue,
              child: Text('$count',
                  style: const TextStyle(
                      color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
            ),
          ),
      ],
    );
  }
}

/// Standard "AppleHub" top bar used across screens.
class AppleHubHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final bool showBackChevron;
  final bool showCart;

  const AppleHubHeader({
    super.key,
    required this.title,
    this.showBack =
... 
