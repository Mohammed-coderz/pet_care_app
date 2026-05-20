import '../../domain/entity/language_entity.dart';

class LanguageModel extends LanguageEntity {
  const LanguageModel({
    required super.id,
    required super.code,
    required super.name,
    required super.nativeName,
  });

  factory LanguageModel.fromJson(Map<String, dynamic> json) {
    return LanguageModel(
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      nativeName: json['native_name'] ?? '',
    );
  }
}