import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_preferences.dart';

/// Satu-satunya tempat yang mengetahui key penyimpanan lokal (Bab 5).
///
/// Screen tidak perlu tahu bagaimana data ditulis; ia hanya memanggil
/// [load], [save], atau [clear]. API yang dipakai adalah
/// [SharedPreferencesAsync] sesuai rekomendasi dokumentasi package.
class LocalPreferencesRepository {
  LocalPreferencesRepository({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const dailyTargetKey = 'daily_target_minutes';
  static const reminderKey = 'reminder_enabled';

  final SharedPreferencesAsync _preferences;

  Future<UserPreferences> load() async {
    final dailyTarget = await _preferences.getInt(dailyTargetKey);
    final reminder = await _preferences.getBool(reminderKey);

    return UserPreferences(
      dailyTargetMinutes:
          dailyTarget ?? UserPreferences.defaults.dailyTargetMinutes,
      reminderEnabled: reminder ?? UserPreferences.defaults.reminderEnabled,
    );
  }

  Future<void> save(UserPreferences value) async {
    await _preferences.setInt(dailyTargetKey, value.dailyTargetMinutes);
    await _preferences.setBool(reminderKey, value.reminderEnabled);
  }

  Future<void> clear() async {
    await _preferences.remove(dailyTargetKey);
    await _preferences.remove(reminderKey);
  }
}
