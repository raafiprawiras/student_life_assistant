/// Model preferensi belajar yang dipakai Bab 5.
///
/// Objek ini immutable. Perubahan nilai dilakukan lewat [copyWith], sehingga
/// state UI dan data tersimpan tidak pernah berbagi referensi yang sama.
class UserPreferences {
  final int dailyTargetMinutes;
  final bool reminderEnabled;

  const UserPreferences({
    required this.dailyTargetMinutes,
    required this.reminderEnabled,
  });

  static const defaults = UserPreferences(
    dailyTargetMinutes: 30,
    reminderEnabled: false,
  );

  UserPreferences copyWith({int? dailyTargetMinutes, bool? reminderEnabled}) {
    return UserPreferences(
      dailyTargetMinutes: dailyTargetMinutes ?? this.dailyTargetMinutes,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    );
  }

  /// Batas yang sama dengan Slider pada screen preferensi.
  static const int minTargetMinutes = 15;
  static const int maxTargetMinutes = 180;
  static const int targetDivisions = 11;
}
