sealed class ApiException implements Exception {
  const ApiException();
}

class NoConnectionException extends ApiException {
  const NoConnectionException();
}

class ServerException extends ApiException {
  const ServerException(this.statusCode);

  final int? statusCode;
}

class BadResponseException extends ApiException {
  const BadResponseException();
}

class UnknownApiException extends ApiException {
  const UnknownApiException();
}
