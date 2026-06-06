class ApiConst {
  ApiConst._();

  // Android Emulator
  // static const String baseUrl = 'http://10.0.2.2/pet_care_api';
  static const String baseUrl = 'https://db27-176-29-25-227.ngrok-free.app/pet_care_api';

  // iOS Simulator or web-like local testing:
  // static const String baseUrl = 'http://localhost/pet_care_api';

  // Real device:
  // static const String baseUrl = 'http://192.168.x.x/pet_care_api';

  static const String register = '/api/auth/register.php';
  static const String login = '/api/auth/login.php';
  static const String refreshToken = '/api/auth/refresh_token.php';
  static const String logout = '/api/auth/logout.php';

  static const String profile = '/api/user/profile.php';
  static const String updateSettings = '/api/user/update_settings.php';
  static const String saveFcmToken = '/api/user/save_fcm_token.php';

  static const String requestEmailVerification = '/api/auth/request_email_verification.php';
  static const String verifyEmailCode = '/api/auth/verify_email_code.php';

}