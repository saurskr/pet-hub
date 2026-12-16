import 'package:flutter_test/flutter_test.dart';
import 'package:pet_hub/app.dart';

void main() {
  testWidgets('shows Pets tab and can switch', (tester) async {
    await tester.pumpWidget(const PetHubApp());
    expect(find.text('Pets'), findsWidgets);
    await tester.tap(find.text('Adopt').last);
    await tester.pump();
    expect(find.text('Browse pets looking for a home.'), findsOneWidget);
  });
}
