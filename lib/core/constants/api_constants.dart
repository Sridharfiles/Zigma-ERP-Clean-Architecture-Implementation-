/// Central API configuration for the Zigma Employee Management System.
abstract final class ApiConstants {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String usersPath = '/users';
  static const String usersEndpoint = '$baseUrl$usersPath';
  static const Duration requestTimeout = Duration(seconds: 15);
  static const int backgroundParseThresholdBytes = 50000;
}

