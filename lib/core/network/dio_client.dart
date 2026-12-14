import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

const openLibraryBaseUrl = 'https://openlibrary.org';

Dio createDie() {
  final dio = Dio(
    BaseOptions(
      baseUrl: openLibraryBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'User-Agent': 'BookWorm/1.0 (portfolio app, github.com/LukaMeletidi/bookworm-flutter)',
      },
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(requestBody: false, responseBody: false),
    );
  }

  return dio;
}
