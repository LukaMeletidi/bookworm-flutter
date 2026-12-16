import 'package:bookworm/core/network/api_exceptions.dart';

String errorMessage(ApiException? error) {
  return switch (error) {
    NoConnectionException() =>
      'No connection. Check your internet and try again.',
    ServerException() => 'The server has a problem. Try again later.',
    BadResponseException() ||
    UnknownApiException() ||
    null => 'Something went wrong. Try again.',
  };
}
