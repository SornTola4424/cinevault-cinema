import 'package:flutter_test/flutter_test.dart';
import 'package:cinevault_cinema/main.dart';

void main() {
  testWidgets('CineBook splash and home shell render', (WidgetTester tester) async {
    await tester.pumpWidget(const CineBookApp());

    // Splash screen shows CineBook branding and tagline
    expect(find.text('Your Movie. Your Moment.'), findsOneWidget);

    // Advance past splash timer
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Home screen greeting and bottom navigation tabs
    expect(find.text('Welcome to CineBook'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsAtLeastNWidgets(1));
    expect(find.text('Tickets'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
