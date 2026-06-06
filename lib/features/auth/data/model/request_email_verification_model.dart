import '../../domain/entity/request_email_verification_entity.dart';

class RequestEmailVerificationModel extends RequestEmailVerificationEntity {
  const RequestEmailVerificationModel({
    required super.verificationId,
    required super.email,
    required super.emailSent,
    required super.emailError,
    required super.expiresAt,
    required super.expiresInSeconds,
    super.verificationCode,
  });

  factory RequestEmailVerificationModel.fromJson(Map<String, dynamic> json) {
    return RequestEmailVerificationModel(
      verificationId: json['verification_id'] ?? 0,
      email: json['email'] ?? '',
      emailSent: _parseBool(json['email_sent']) ?? false,
      emailError: json['email_error'],
      expiresAt: json['expires_at'] ?? '',
      expiresInSeconds: json['expires_in_seconds'] ?? 0,

      // Local testing only. Production may hide it.
      verificationCode: json['verification_code'],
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