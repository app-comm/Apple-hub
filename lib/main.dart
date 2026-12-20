import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants.dart';
import 'core/theme.dart';
import 'screens/checkout_screen.dart';
import 'screens/details_screen.dart';
import 'screens/login_screen.dart';
import 'screens/success_screen.dart';
import 'screens/store_shell.dart';
import 'state/cart.dart';
import 'state/theme_controller.dart';

void main() {
  runApp(const AppleHubApp());
}

class AppleHubApp extends StatelessWidget {
  const AppleHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Cart()),
        ChangeNotifierProvider(create: (_) => ThemeController()),
      ],
      child: const _AppleHubMaterialApp(),
    );
  }
}

class _AppleHubMaterialApp extends StatelessWidget {
  const _AppleHubMaterialApp();

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();

    return MaterialApp(
      title: 'Apple Hub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeController.isDark ? ThemeMode.dark : ThemeMode.light,
      themeAnimationDuration: const Duration(milliseconds: 250),
      themeAnimationCurve: Curves.easeInOut,
      initialRoute: '/login',
      builder: (context, child) {
        final width = MediaQuery.sizeOf(context).width;
        if (width <= 900 || child == null) {
          return child ?? const SizedBox.shrink();
        }
        return ColoredBox(
          color: AppColors.bg,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 32,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipRect(child: child),
              ),
            ),
          ),
        );
      },
      routes: {
        '/': (context) => const StoreShell(),
        '/login': (context) => const LoginScreen(),
        '/catalog': (context) => const StoreShell(initialIndex: 1),
        '/bag': (context) => const StoreShell(initialIndex: 2),
        '/checkout': (context) => const CheckoutScreen(),
        '/profile': (context) => const StoreShell(initialIndex: 3),
        '/success': (context) {
          final args = (ModalRoute.of(context)?.settings.arguments as Map?) ??
              const {};
          return SuccessScreen(
            total: (args['total'] as int?) ?? 0,
            delivery: (args['delivery'] as String?) ??
                'Express \u2014 within 3 hours',
          );
        },
      },
      onGenerateRoute: (settings) {
        if (settings.name?.startsWith('/details/') ?? false) {
          final id = settings.name!.split('/').last;
          return MaterialPageRoute(
            builder: (_) => DetailsScreen(productId: id),
          );
        }
        return null;
      },
    );
  }
}
