import 'package:flutter_test/flutter_test.dart';
import 'package:apple_hub/core/constants.dart';
import 'package:apple_hub/main.dart';

void main() {
  testWidgets('Home screen renders hero and categories', (tester) async {
    await tester.pumpWidget(const AppleHubApp());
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
