abstract class ApiEndpoints {
  // API Base URL
  static const String baseUrl = String.fromEnvironment(
    "API_BASE_URL",
    defaultValue: 'http://127.0.0.1:8000/api',
  );

  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
}
