import 'package:shared_preferences/shared_preferences.dart';

/// Keeps read flags on the device so they survive an app restart.
class NoticesLocalStore {
  NoticesLocalStore(this._prefs);

  static const _key = 'read_notice_ids';
  final SharedPreferences _prefs;

  Set<String> readIds() => (_prefs.getStringList(_key) ?? const []).toSet();

  Future<void> addRead(Iterable<String> ids) =>
      _prefs.setStringList(_key, {...readIds(), ...ids}.toList());
}
