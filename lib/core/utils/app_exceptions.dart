// lib/core/utils/app_exceptions.dart
//
// PURPOSE
// -------
// Custom exception hierarchy so providers/UI can catch specific,
// meaningful error types instead of generic Exception/Error, and show
// the right widget (NoInternetWidget vs ErrorWidget vs EmptyStateWidget).

class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

/// No internet connection at all (checked via connectivity_plus
/// before the request is even attempted).
class NoInternetException extends AppException {
  const NoInternetException([
    super.message = 'No internet connection. Please check your network and try again.',
  ]);
}

/// The request reached the server but got back a non-2xx status code.
class ApiException extends AppException {
  final int? statusCode;
  const ApiException(super.message, {this.statusCode});
}

/// The request timed out.
class TimeoutException extends AppException {
  const TimeoutException([
    super.message = 'The request timed out. Please try again.',
  ]);
}

/// The response body couldn't be parsed into the expected shape.
class ParsingException extends AppException {
  const ParsingException([
    super.message = 'Something went wrong while reading the response.',
  ]);
}
