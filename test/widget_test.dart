import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:apple_hub/core/constants.dart';
import 'package:apple_hub/main.dart';

void main() {
  testWidgets('Login screen opens the storefront as a guest', (tester) async {
    await tester.pumpWidget(const AppleHubApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Apple Hub'), findsOneWidget);
    expect(find.text('iPhone 16 Pro'), findsNothing);
    expect(find.byTooltip('Switch to dark mode'), findsOneWidget);

    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to light mode'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Continue as guest'));
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();

    expect(find.text('iPhone 16 Pro'), findsWidgets);
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Explore'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Explore'), findsWidgets);
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Bag'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Your bag is empty'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Profile'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsWidgets);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
  });

  testWidgets('Home screen renders hero and supports theme switching',
      (tester) async {
    await tester.pumpWidget(const AppleHubApp());
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Continue as guest'));
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();
    expect(find.text('AppleHub'), findsWidgets);
    expect(find.text('iPhone 16 Pro'), findsWidgets);

    expect(find.byTooltip('Switch to dark mode'), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold).first).backgroundColor,
      const Color(0xFF101116),
    );

    await tester.tap(find.byTooltip('Switch to light mode'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold).first).backgroundColor,
      AppColors.bg,
    );
  });
}
