import 'package:flutter_test/flutter_test.dart';
import 'package:school_parent_app/main.dart';

void main() {
  testWidgets('ParentApp mount smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ParentApp());
  });
}
