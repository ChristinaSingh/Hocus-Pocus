class SettingsModel {
  final int? status;
  final SettingsData? data;

  SettingsModel({this.status, this.data});

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      status: json['status'],
      data: json['data'] != null ? SettingsData.fromJson(json['data']) : null,
    );
  }
}

class SettingsData {
  final String? language;
  final bool? soundEnabled;
  final bool? vibrationEnabled;
  final bool? notificationsEnabled;
  final bool? autoUpdateEnabled;

  SettingsData({
    this.language,
    this.soundEnabled,
    this.vibrationEnabled,
    this.notificationsEnabled,
    this.autoUpdateEnabled,
  });

  factory SettingsData.fromJson(Map<String, dynamic> json) {
    return SettingsData(
      language: json['language'],
      soundEnabled: json['sound_enabled'],
      vibrationEnabled: json['vibration_enabled'],
      notificationsEnabled: json['notifications_enabled'],
      autoUpdateEnabled: json['auto_update_enabled'],
    );
  }
}