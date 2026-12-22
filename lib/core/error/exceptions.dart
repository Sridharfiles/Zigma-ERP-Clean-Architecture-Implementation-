/// Base exception for data-layer failures in the Zigma Employee Management System.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Thrown when the remote server returns a non-success HTTP status code.
final class ServerException extends AppException {
  const ServerException({
    required this.statusCode,
    String? message,
  }) : super(message ?? 'Server responded with status code $statusCode.');

  final int statusCode;
}

/// Thrown when a network request fails or times out.
final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Unable to reach the server. Please check your connection.',
  ]);
}

/// Thrown when response parsing fails due to unexpected payload structure.
final class DataParsingException extends AppException {
  const DataParsingException([
    super.message = 'Failed to parse employee data from the server.',
  ]);
}

