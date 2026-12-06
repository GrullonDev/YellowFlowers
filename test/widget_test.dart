import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yellow_flowers/features/garden/models/daily_mood.dart';
import 'package:yellow_flowers/features/garden/widgets/comfort_preference_picker.dart';

void main() {
  testWidgets('the comfort preference can be selected and cleared', (
    tester,
  ) async {
    ComfortAction? preferred;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => ComfortPreferencePicker(
              actions: ComfortAction.values,
              preferred: preferred,
              onChanged: (value) => setState(() => preferred = value),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Sin preferencia'), findsOneWidget);
    await tester.tap(find.byType(DropdownButton<ComfortAction>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Colorear').last);
    await tester.pumpAndSettle();
    expect(preferred, ComfortAction.mandala);

    await tester.tap(find.text('Quitar preferencia'));
    await tester.pumpAndSettle();
    expect(preferred, isNull);
    expect(find.text('Sin preferencia'), findsOneWidget);
  });
}
