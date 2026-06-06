class RequestEmailVerificationEntity {
  final int verificationId;
  final String email;
  final bool emailSent;
  final String? emailError;
  final String expiresAt;
  final int expiresInSeconds;
  final String? verificationCode;

  const RequestEmailVerificationEntity({
    required this.verificationId,
    required this.email,
    required this.emailSent,
    required this.emailError,
    required this.expiresAt,
    required this.expiresInSeconds,
    this.verificationCode,
  });
}