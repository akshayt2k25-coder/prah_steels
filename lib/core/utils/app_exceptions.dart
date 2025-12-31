/// Base class for all API-related exceptions
class AppException implements Exception {
  final String message;
  final String prefix;
  final dynamic cause; // optional: holds underlying error if any

  AppException([this.message = '', this.prefix = '', this.cause]);

  @override
  String toString() {
    final causeMessage = cause != null ? '\nCaused by: $cause' : '';
    return '$prefix$message$causeMessage';
  }
}

/// Thrown when there’s a network or communication failure.
class FetchDataException extends AppException {
  FetchDataException(String message, [dynamic cause])
      : super(message, 'Error During Communication: ', cause);
}

/// Thrown when an API request times out.
class FetchDataTimeOutException extends AppException {
  FetchDataTimeOutException(String message, [dynamic cause])
      : super(message, 'Connection Timeout: ', cause);
}

/// Thrown for HTTP 400 (Bad Request)
class BadRequestException extends AppException {
  BadRequestException(String message, [dynamic cause])
      : super(message, 'Invalid Request: ', cause);
}

/// Thrown for HTTP 401 / 403 (Unauthorized or Forbidden)
class UnauthorisedException extends AppException {
  UnauthorisedException(String message, [dynamic cause])
      : super(message, 'Unauthorised: ', cause);
}

/// Thrown for invalid user input or data formatting.
class InvalidInputException extends AppException {
  InvalidInputException(String message, [dynamic cause])
      : super(message, 'Invalid Input: ', cause);
}

/// Thrown for HTTP 404 (Resource Not Found)
class NotFoundException extends AppException {
  NotFoundException(String message, [dynamic cause])
      : super(message, 'Not Found: ', cause);
}

/// Thrown for HTTP 500 or other server-side errors
class ServerException extends AppException {
  ServerException(String message, [dynamic cause])
      : super(message, 'Server Error: ', cause);
}



// class AppException implements Exception {
//   final String _message;
//   final String _prefix;

//   AppException([this._message = '', this._prefix = '']);

//   @override
//   String toString() {
//     return "$_prefix$_message";
//   }
// }

// class FetchDataException extends AppException {
//   FetchDataException(String message)
//       : super(message, "Error During Communication: ");
// }

// class FetchDataTimeOutException extends AppException {
//   FetchDataTimeOutException(String message)
//       : super(message, "Error During Communication: ");
// }

// class BadRequestException extends AppException {
//   BadRequestException(String message) : super(message, "Invalid Request: ");
// }
 
// class UnauthorisedException extends AppException {
//   UnauthorisedException(String message) : super(message, "Unauthorised: ");
// }

// class InvalidInputException extends AppException {
//   InvalidInputException(String message) : super(message, "Invalid Input: ");
// }
