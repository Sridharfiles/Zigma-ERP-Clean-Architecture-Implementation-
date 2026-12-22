sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

final class ServerException extends AppException {
  const ServerException({
    required this.statusCode,
    String? message,
  }) : super(message ?? 'Server responded with status code $statusCode.');

  final int statusCode;
}

final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Unable to reach the server. Please check your connection.',
  ]);
}

final class DataParsingException extends AppException {
  const DataParsingException([
    super.message = 'Failed to parse employee data from the server.',
  ]);
}

