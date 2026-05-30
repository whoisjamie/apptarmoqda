import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/features/applications/domain/entities/application_stage.dart';
import 'package:tarmoqda_candidate/features/applications/presentation/widgets/application_timeline.dart';

void main() {
  testWidgets('rejected timeline does not render successful terminal stages', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ApplicationTimeline(currentStage: ApplicationStage.rejected),
        ),
      ),
    );

    expect(find.text('Yuborilgan'), findsOneWidget);
    expect(find.text('Rad etilgan'), findsOneWidget);
    expect(find.text('Ishga qabul'), findsNothing);
  });
}
