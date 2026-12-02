import 'package:flutter_test/flutter_test.dart';
import 'package:tamakmukto_jibon/main.dart';

void main() {
  testWidgets('App renders splash screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TamakmuktoJibonApp());

    // Verify that the title on splash screen is found.
    expect(find.text('তামাকমুক্ত জীবন'), findsOneWidget);

    // Advance timer to complete splash screen navigation delay
    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pump();
  });
}

