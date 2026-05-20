import '../../domain/entity/user_type_entity.dart';

class UserTypeModel extends UserTypeEntity {
  const UserTypeModel({
    required super.id,
    super.name,
    required super.code,
  });

  factory UserTypeModel.fromJson(Map<String, dynamic> json) {
    return UserTypeModel(
      id: json['id'] ?? 0,
      name: json['name'],
      code: json['code'] ?? '',
    );
  }
}