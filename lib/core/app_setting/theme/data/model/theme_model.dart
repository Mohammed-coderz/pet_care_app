import 'package:flutter/material.dart';

import '../../domain/entity/theme_entity.dart';

class ThemeModel extends ThemeEntity {
  const ThemeModel({
    required super.themeMode,
  });

  factory ThemeModel.fromStorage(String? value) {
    if (value == 'dark') {
      return const ThemeModel(
        themeMode: ThemeMode.dark,
      );
    }

    return const ThemeModel(
      themeMode: ThemeMode.light,
    );
  }

  String toStorage() {
    return themeMode == ThemeMode.dark ? 'dark' : 'light';
  }
}