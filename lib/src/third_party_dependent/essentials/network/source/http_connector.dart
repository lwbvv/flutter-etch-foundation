import 'package:dio/dio.dart' as dio;

import '../../../../pure/essential/index.dart';
import '../../result.dart';
import 'data.dart';
import 'http_config.dart';
import 'target.dart';

enum InterceptorAction { next, reject }

/// network library를 사용할 때 dio를 밖으로 노출시키지 않기 위해
/// typedef로 dio를 참조하지 않고 network만 참조하도록 함.
typedef Interceptor = dio.Interceptor;
typedef ResponseType = dio.ResponseType;
typedef CancelToken = dio.CancelToken;
typedef ProgressCallback = dio.ProgressCallback;
typedef RequestOptions = dio.RequestOptions;
typedef RequestInterceptorHandler = dio.RequestInterceptorHandler;
typedef NetworkException = dio.DioException;
typedef ErrorInterceptorHandler = dio.ErrorInterceptorHandler;
typedef ResponseInterceptorHandler = dio.ResponseInterceptorHandler;

/// 서비스에서 사용하는 네트워크 라이브러리를 조금 더 쓰기 쉽게 만들고
/// third party library인 dio와 서비스간의 직접적인 의존을 격리시키기 위한 래퍼 클래스이다
class HttpConnector {
  /// [connectTimeout], [receiveTimeout], [sendTimeout]에 쓰임
  static const int _timeoutMilliseconds = 60 * 1000;

  final dio.Dio _connector;

  HttpConnector({
    required List<Interceptor> interceptors,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
  }) : _connector = dio.Dio(
         dio.BaseOptions(
           connectTimeout:
               connectTimeout ??
               const Duration(milliseconds: _timeoutMilliseconds),
           receiveTimeout:
               receiveTimeout ??
               const Duration(milliseconds: _timeoutMilliseconds),
           sendTimeout:
               sendTimeout ??
               const Duration(milliseconds: _timeoutMilliseconds),
         ),
       )..interceptors.addAll(interceptors);

  Future<Result<Response, NetworkError>> request(
    Target target, {
    ResponseType responseType = ResponseType.json,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    Logger.d('[${target.method.rawValue}] ${target.baseUrl}${target.path}');
    try {
      final dio.Response response = await _connector.request(
        target.baseUrl + target.path,
        data: target.body,
        queryParameters: target.queryParameters,
        options: dio.Options(
          headers: target.headerOption.customHeaders,
          method: target.method.rawValue,
          contentType: target.headerOption.contentType.value,
          responseType: responseType,
        ),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      if (target.method == HttpMethod.get && response.data == null) {
        assert(false, 'data가 없어 한 번 확인해 봐');
        return Result.failure(NoResponseValueError('data가 없어 한 번 확인해 봐'));
      }

      Logger.d('[${target.method.rawValue}] ${target.path} → ${response.statusCode}');
      return Result.ok(response);
    } on NetworkException catch (e) {
      Logger.e('NetworkException: ${e}');
      return Result.failure(
        ConnectionError.fromRawError(type: e.type, response: e.response),
      );
    } catch (e) {
      Logger.e('Unknown Exception: ${e}');
      return Result.failure(ConnectionError(type: ConnectionErrorType.unknown));
    }
  }

  Future<Result<Response, NetworkError>> fetch(
    RequestOptions requestOptions,
  ) async {
    Logger.d('[FETCH] ${requestOptions.method} ${requestOptions.path}');
    try {
      final response = await _connector.fetch(requestOptions);
      Logger.d('[FETCH] ${requestOptions.path} → ${response.statusCode}');
      return Result.ok(response);
    } on NetworkException catch (e) {
      Logger.e('NetworkException: ${e}');
      return Result.failure(
        ConnectionError.fromRawError(type: e.type, response: e.response),
      );
    } catch (e) {
      Logger.e('Unknown Exception: ${e}');
      return Result.failure(ConnectionError(type: ConnectionErrorType.unknown));
    }
  }
}
