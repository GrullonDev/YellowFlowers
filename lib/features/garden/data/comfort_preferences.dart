import 'package:shared_preferences/shared_preferences.dart';
import 'package:yellow_flowers/features/garden/models/daily_mood.dart';

/// Preferencia opcional del dispositivo, separada del historial de ánimo.
class ComfortPreferences {
  const ComfortPreferences(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'garden_preferred_comfort_action';

  ComfortAction? get preferred {
    final stored = _prefs.getString(_key);
    for (final action in ComfortAction.values) {
      if (action.name == stored) return action;
    }
    return null;
  }

  Future<bool> setPreferred(ComfortAction? action) => action == null
      ? _prefs.remove(_key)
      : _prefs.setString(_key, action.name);
}
