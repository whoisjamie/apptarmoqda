import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tarmoqda_candidate/app/app.dart';

void main() {
  testWidgets('renders candidate app splash', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: App()));

    expect(find.text('TARMOQDA'), findsOneWidget);
  });
}
