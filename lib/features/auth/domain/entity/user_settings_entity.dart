import 'language_entity.dart';

class UserSettingsEntity {
  final LanguageEntity? language;
  final int? languageId;
  final bool notificationsEnabled;
  final bool darkModeEnabled;

  const UserSettingsEntity({
    this.language,
    this.languageId,
    required this.notificationsEnabled,
    required this.darkModeEnabled,
  });
}