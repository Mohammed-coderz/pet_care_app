import '../../domain/entity/theme_entity.dart';
import '../../domain/repository/theme_repository.dart';
import '../datasource/theme_local_datasource.dart';
import '../model/theme_model.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final ThemeLocalDatasource themeLocalDatasource;

  ThemeRepositoryImpl({
    required this.themeLocalDatasource,
  });

  @override
  Future<ThemeEntity> getTheme() async {
    return await themeLocalDatasource.getTheme();
  }

  @override
  Future<void> saveTheme({
    required ThemeEntity themeEntity,
  }) async {
    final themeModel = ThemeModel(
      themeMode: themeEntity.themeMode,
    );

    await themeLocalDatasource.saveTheme(
      themeModel: themeModel,
    );
  }
}