import 'package:bookworm/core/network/api_exceptions.dart';
import 'package:bookworm/features/search/data/book_search_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

Dio fakeDio(
  void Function(RequestOptions options, RequestInterceptorHandler handler)
  onRequest,
) {
  final dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
  dio.interceptors.add(InterceptorsWrapper(onRequest: onRequest));
  return dio;
}

Response<dynamic> okResponse(RequestOptions options, Object? data) {
  return Response(requestOptions: options, statusCode: 200, data: data);
}

void main() {
  test('sends the query and parses the books', () async {
    late RequestOptions sent;
    final repository = BookSearchRepository(
      fakeDio((options, handler) {
        sent = options;
        handler.resolve(
          okResponse(options, {
            'numFound': 42,
            'docs': [
              {
                'key': '/works/OL1W',
                'title': 'Dune',
                'author_name': ['Frank Herbert'],
                'first_publish_year': 1965,
                'cover_i': 1,
              },
            ],
          }),
        );
      }),
    );

    final result = await repository.search('dune', page: 2);

    expect(sent.path, '/search.json');
    expect(sent.queryParameters['q'], 'dune');
    expect(sent.queryParameters['page'], 2);
    expect(result.totalFound, 42);
    expect(result.books.single.title, 'Dune');
  });

  test('maps timeouts to NoConnectionException', () {
    final repository = BookSearchRepository(
      fakeDio((options, handler) {
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.connectionTimeout,
          ),
        );
      }),
    );

    expect(
      () => repository.search('dune'),
      throwsA(isA<NoConnectionException>()),
    );
  });

  test('maps a 500 response to ServerException', () {
    final repository = BookSearchRepository(
      fakeDio((options, handler) {
        handler.reject(
          DioException.badResponse(
            statusCode: 500,
            requestOptions: options,
            response: Response(requestOptions: options, statusCode: 500),
          ),
        );
      }),
    );

    expect(
      () => repository.search('dune'),
      throwsA(
        isA<ServerException>().having((e) => e.statusCode, 'statusCode', 500),
      ),
    );
  });

  test('maps a non-JSON body to BadResponseException', () {
    final repository = BookSearchRepository(
      fakeDio((options, handler) {
        handler.resolve(okResponse(options, '<html>not json</html>'));
      }),
    );

    expect(
      () => repository.search('dune'),
      throwsA(isA<BadResponseException>()),
    );
  });

  test('maps a book without a title to BadResponseException', () {
    final repository = BookSearchRepository(
      fakeDio((options, handler) {
        handler.resolve(
          okResponse(options, {
            'numFound': 1,
            'docs': [
              {'key': '/works/OL1W'},
            ],
          }),
        );
      }),
    );

    expect(
      () => repository.search('dune'),
      throwsA(isA<BadResponseException>()),
    );
  });
}
