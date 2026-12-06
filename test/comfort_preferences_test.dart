import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yellow_flowers/features/garden/data/comfort_preferences.dart';
import 'package:yellow_flowers/features/garden/models/daily_mood.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'optional preference persists and can be removed independently',
    () async {
      SharedPreferences.setMockInitialValues({'mood_checkin_2026-12-06': '9'});
      final prefs = await SharedPreferences.getInstance();
      final preferences = ComfortPreferences(prefs);
      expect(preferences.preferred, isNull);

      expect(await preferences.setPreferred(ComfortAction.mandala), isTrue);
      expect(ComfortPreferences(prefs).preferred, ComfortAction.mandala);

      expect(await preferences.setPreferred(null), isTrue);
      expect(ComfortPreferences(prefs).preferred, isNull);
      expect(prefs.getString('mood_checkin_2026-12-06'), '9');
    },
  );

  test('unknown saved action falls back to the mood order', () async {
    SharedPreferences.setMockInitialValues({
      'garden_preferred_comfort_action': 'not_an_action',
    });
    final prefs = await SharedPreferences.getInstance();
    expect(ComfortPreferences(prefs).preferred, isNull);
  });
}
