import '../entity/theme_entity.dart';

abstract class ThemeRepository {
  Future<ThemeEntity> getTheme();

  Future<void> saveTheme({
    required ThemeEntity themeEntity,
  });
}