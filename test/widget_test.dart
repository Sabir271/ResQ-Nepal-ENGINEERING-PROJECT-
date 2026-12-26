
import 'package:flutter_test/flutter_test.dart';
import 'package:resq_nepal/main.dart';

void main() {
  testWidgets('ResQ Nepal app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const ResQNepalApp());

    expect(find.text('ResQ Nepal Database Test'), findsOneWidget);
    expect(find.text('SQLite database verification'), findsOneWidget);
  });
}
