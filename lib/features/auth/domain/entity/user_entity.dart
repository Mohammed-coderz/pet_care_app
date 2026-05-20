import 'user_settings_entity.dart';
import 'user_type_entity.dart';

class UserEntity {
  final int id;
  final UserTypeEntity? userType;
  final String fullName;
  final String username;
  final String email;
  final String phone;
  final String? profileImage;
  final String? gender;
  final String? birthDate;
  final bool? isEmailVerified;
  final bool? isPhoneVerified;
  final String? accountStatus;
  final String? lastLoginAt;
  final String? createdAt;
  final String? updatedAt;
  final UserSettingsEntity? settings;

  const UserEntity({
    required this.id,
    required this.userType,
    required this.fullName,
    required this.username,
    required this.email,
    required this.phone,
    this.profileImage,
    this.gender,
    this.birthDate,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.accountStatus,
    this.lastLoginAt,
    this.createdAt,
    this.updatedAt,
    this.settings,
  });
}





