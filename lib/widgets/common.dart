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
class OwnerAvatar extends StatelessWidget {
  final double radius;
  const OwnerAvatar({super.key, this.radius = 18});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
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
    this.showBack = false,
    this.showBackChevron = false,
    this.showCart = true,
  });

  /// 64px bar plus the status-bar height, so the SafeArea inside doesn't squeeze it.
  @override
  Size get preferredSize {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    final top = views.isEmpty
        ? 0.0
        : views.first.padding.top / views.first.devicePixelRatio;
    return Size.fromHeight(64 + top);
  }

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 12, 6),
          child: Row(
            children: [
              if (showBack)
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(Icons.arrow_back_ios_new,
                      size: 18, color: AppColors.textDark),
                ),
              const AppleLogo(size: 20),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark)),
                    Text(AppInfo.storeTag,
                        style: TextStyle(
                            fontSize: 8,
                            letterSpacing: 1.2,
                            color: AppColors.grey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const ThemeToggleButton(),
              if (showCart)
                CartIconWithBadge(
                    onTap: () => Navigator.of(context).pushNamed('/bag')),
              const SizedBox(width: 4),
              const OwnerAvatar(radius: 18),
            ],
          ),
        ),
      ),
    );
  }
}

/// Rounded quantity stepper (blue + button, grey - button).
class QtyStepper extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final Color minusColor;

  const QtyStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.minusColor = const Color(0xFFE5E5EC),
  });

  @override
  Widget build(BuildContext context) {
    watchTheme(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _circle(Icons.remove, minusColor, () => onChanged(value - 1)),
          SizedBox(
            width: 34,
            child: Text('$value',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 16)),
          ),
          _circle(Icons.add, AppColors.blue, () => onChanged(value + 1)),
        ],
      ),
    );
  }

  Widget _circle(IconData icon, Color color, VoidCallback onTap) {
    return Material(
      color: color,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
            width: 30, height: 30, child: Icon(icon, color: _iconColor(color), size: 18)),
      ),
    );
  }

  Color _iconColor(Color bg) =>
      bg == AppColors.blue ? Colors.white : AppColors.textDark;
}
