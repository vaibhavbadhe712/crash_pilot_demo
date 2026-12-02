/// Typed network exceptions mapped by [NetworkService].
abstract class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  const NetworkException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class NoInternetException extends NetworkException {
  const NoInternetException([super.message = 'No internet connection']);
}

class BadRequestException extends NetworkException {
  const BadRequestException([super.message = 'Bad request'])
      : super(statusCode: 400);
}

class UnauthorizedException extends NetworkException {
  const UnauthorizedException([super.message = 'Session expired'])
      : super(statusCode: 401);
}

class NotFoundException extends NetworkException {
  const NotFoundException([super.message = 'Resource not found'])
      : super(statusCode: 404);
}

class ServerException extends NetworkException {
  const ServerException([super.message = 'Internal server error'])
      : super(statusCode: 500);
}
