import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bgkit/main.dart';

void main() {
  testWidgets('BGKit app launches correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: BGKitApp(),
      ),
    );

    // Verify that the app title appears
    expect(find.text('BGKit'), findsOneWidget);

    // Verify that the main button appears
    expect(find.text('Select from Photos'), findsOneWidget);
  });
}