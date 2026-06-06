import '../../domain/entity/verify_email_code_entity.dart';

class VerifyEmailCodeModel extends VerifyEmailCodeEntity {
  const VerifyEmailCodeModel({
    required super.isEmailVerified,
  });

  factory VerifyEmailCodeModel.fromJson(Map<String, dynamic> json) {
    return VerifyEmailCodeModel(
      isEmailVerified: _parseBool(json['is_email_verified']) ?? false,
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