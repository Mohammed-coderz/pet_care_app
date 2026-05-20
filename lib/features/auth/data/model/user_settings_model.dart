import '../../domain/entity/user_settings_entity.dart';
import 'language_model.dart';

class UserSettingsModel extends UserSettingsEntity {
  const UserSettingsModel({
    super.language,
    super.languageId,
    required super.notificationsEnabled,
    required super.darkModeEnabled,
  });

  factory UserSettingsModel.fromJson(Map<String, dynamic> json) {
    return UserSettingsModel(
      language: json['language'] != null
          ? LanguageModel.fromJson(json['language'])
          : null,
      languageId: json['language_id'],
      notificationsEnabled: _parseBool(json['notifications_enabled']) ?? true,
      darkModeEnabled: _parseBool(json['dark_mode_enabled']) ?? false,
    );
  }

  static bool? _parseBool(dynamic value) {
    if (value == null) return null;

    if (value is bool) return value;

    if (value is int) return value == 1;

    if (value is String) {
      return value == '1' || value.toLowerCase() == 'true';
    }

    return null;
  }
}