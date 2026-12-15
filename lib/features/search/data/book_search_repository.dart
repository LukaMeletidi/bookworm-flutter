import 'package:bookworm/core/network/api_exceptions.dart';
import 'package:bookworm/features/search/domain/book_search_result.dart';
import 'package:bookworm/features/search/data/book_dto.dart';
import 'package:dio/dio.dart';

class BookSearchRepository {
  BookSearchRepository(this._dio);

  final Dio _dio;

  static const pageSize = 20;

  Future<BookSearchResult> search(String query, {int page = 1}) async {
    try {
      final response = await _dio.get<dynamic>(
        '/search.json',
        queryParameters: {
          'q': query,
          'page': page,
          'limit': pageSize,
          'fields': 'key,title,author_name,first_publish_year,cover_i',
        },
      );
      return _parse(response.data);
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  BookSearchResult _parse(dynamic data) {
    if (data is! Map<String, dynamic>) throw const BadResponseException();
    try {
      final docs = data['docs'] as List<dynamic>;
      final books = docs
          .map((doc) => BookDto.fromJson(doc as Map<String, dynamic>).toBook())
          .toList();
      return BookSearchResult(
        books: books,
        totalFound: data['numFound'] as int,
      );
    } on TypeError {
      throw const BadResponseException();
    }
  }

  ApiException _mapError(DioException error) {
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError => const NoConnectionException(),
      DioExceptionType.badResponse => ServerException(
        error.response?.statusCode,
      ),
      _ => const UnknownApiException(),
    };
  }
}
