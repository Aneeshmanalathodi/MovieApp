class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => 'AppException: $message (Code: ${code ?? 'N/A'})';
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message, code: 'NETWORK_ERROR');
}

class ServerException extends AppException {
  ServerException(String message) : super(message, code: 'SERVER_ERROR');
}

class ApiException extends AppException {
  final int statusCode;

  ApiException(String message, this.statusCode) : super(message, code: 'API_ERROR_$statusCode');
}

class NotFoundException extends AppException {
  NotFoundException(String message) : super(message, code: 'NOT_FOUND');
}