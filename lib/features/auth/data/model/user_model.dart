import '../../domain/entity/user_entity.dart';
import 'user_settings_model.dart';
import 'user_type_model.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.userType,
    required super.fullName,
    required super.username,
    required super.email,
    required super.phone,
    super.profileImage,
    super.gender,
    super.birthDate,
    super.isEmailVerified,
    super.isPhoneVerified,
    super.accountStatus,
    super.lastLoginAt,
    super.createdAt,
    super.updatedAt,
    super.settings,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      userType: json['user_type'] != null
          ? UserTypeModel.fromJson(json['user_type'])
          : null,
      fullName: json['full_name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImage: json['profile_image'],
      gender: json['gender'],
      birthDate: json['birth_date'],
      isEmailVerified: _parseBool(json['is_email_verified']),
      isPhoneVerified: _parseBool(json['is_phone_verified']),
      accountStatus: json['account_status'],
      lastLoginAt: json['last_login_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      settings: json['settings'] != null
          ? UserSettingsModel.fromJson(json['settings'])
          : null,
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