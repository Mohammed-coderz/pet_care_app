import '../../../../constant/app_const.dart';
import '../../../../storage/secure_storage_helper.dart';
import '../model/theme_model.dart';

abstract class ThemeLocalDatasource {
  Future<ThemeModel> getTheme();

  Future<void> saveTheme({
    required ThemeModel themeModel,
  });
}

class ThemeLocalDatasourceImpl implements ThemeLocalDatasource {
  @override
  Future<ThemeModel> getTheme() async {
    final savedTheme = await SecureStorageHelper.read(
      key: AppConst.themeModeKey,
    );

    return ThemeModel.fromStorage(savedTheme);
  }

  @override
  Future<void> saveTheme({
    required ThemeModel themeModel,
  }) async {
    await SecureStorageHelper.write(
      key: AppConst.themeModeKey,
      value: themeModel.toStorage(),
    );

  }
}