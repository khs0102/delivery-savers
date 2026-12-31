import 'package:delivery_savers/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('앱을 켜면 첫 화면이 보인다', (tester) async {
    await tester.pumpWidget(const DeliverySaversApp());

    expect(find.text('Delivery Savers'), findsOneWidget);
  });
}
