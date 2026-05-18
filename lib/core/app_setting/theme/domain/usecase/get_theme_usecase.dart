import '../entity/theme_entity.dart';
import '../repository/theme_repository.dart';

class GetThemeUsecase {
  final ThemeRepository themeRepository;

  GetThemeUsecase({
    required this.themeRepository,
  });

  Future<ThemeEntity> call() async {
    return await themeRepository.getTheme();
  }
}