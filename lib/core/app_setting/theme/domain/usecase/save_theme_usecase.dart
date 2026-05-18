import '../entity/theme_entity.dart';
import '../repository/theme_repository.dart';

class SaveThemeUsecase {
  final ThemeRepository themeRepository;

  SaveThemeUsecase({
    required this.themeRepository,
  });

  Future<void> call({
    required ThemeEntity themeEntity,
  }) async {
    await themeRepository.saveTheme(
      themeEntity: themeEntity,
    );
  }
}