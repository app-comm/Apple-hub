import 'package:flutter_test/flutter_test.dart';
import 'package:apple_hub/main.dart';

void main() {
  testWidgets('Home screen renders hero and categories', (tester) async {
    await tester.pumpWidget(const AppleHubApp());
    await tester.pumpAndSettle();
    expect(find.text('AppleHub'), findsWidgets);
    expect(find.text('iPhone 16 Pro'), findsWidgets);
  });
}
