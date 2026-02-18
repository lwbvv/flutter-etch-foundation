import 'package:dio/dio.dart' as dio;

import '../../../../pure/essential/index.dart';

/// network library를 사용할 때 dio를 밖으로 노출시키지 않기 위해
/// typedef로 dio를 참조하지 않고 network만 참조하도록 함.
typedef Response = dio.Response;

sealed class NetworkError extends CommonError {
  NetworkError(super.message);
}

class NoResponseValueError extends NetworkError {
  NoResponseValueError(super.message);
}

class AuthorizationError extends NetworkError {
  AuthorizationError(super.message);
}

class NotFoundError extends NetworkError {
  NotFoundError(super.message);
}

class ParsingError extends NetworkError {
  ParsingError(super.message);
}

/// 원래 core layer에 있어야 되는데 개발 편의상 foundation에 넣어놓음
/// ApiError는 서비스에 따라서 달라질 수 있음
class ApiError extends NetworkError {
  final String? code;
  final int httpStatus;
  final String path;

  ApiError(this.code, super.message, this.httpStatus, this.path);
}

/**
 * 이 부분은 core에서 백엔드의 인터페이스에 맞춰 구현한다
 * class BackendError extends NetworkError {
 *  final String? status;
 *  final String? errorCode;
 *  final String? description;
 *
 *  BackendError({
 *  this.status,
 *  this.errorCode,
 *  this.description,
 *  });
 *  }
 */

enum ConnectionErrorType {
  /// Caused by a connection timeout.
  connectionTimeout,

  /// It occurs when url is sent timeout.
  sendTimeout,

  /// It occurs when receiving timeout.
  receiveTimeout,

  /// Caused by an incorrect certificate as configured by [ValidateCertificate].
  badCertificate,

  /// The [DioException] was caused by an incorrect status code as configured by
  /// [ValidateStatus].
  badResponse,

  /// When the request is cancelled, dio will throw a error with this type.
  cancel,

  /// Caused for example by a `xhr.onError` or SocketExceptions.
  connectionError,

  /// Default error type, Some other [Error]. In this case, you can use the
  /// [DioException.error] if it is not null.
  unknown,
}

class ConnectionError extends NetworkError {
  final Response? response;
  final ConnectionErrorType type;

  /// Todo: 개발 완료하고 네트워크 에러 일어나는 부분은 전부 파일 로깅
  /// network library에서 내려주는게 아닌 실제로 api 매핑하는 곳에서 내려주는 에러인지
  /// 판단하기 위해 만든 값
  /// 로깅할 용도임
  /// 파일 로깅 코드가 마무리 되면 없애도 됨.
  final bool isManual;

  ConnectionError({
    required this.type,
    this.response,
    this.isManual = false,
    String? message,
  }) : super(message = message ?? type.name);

  factory ConnectionError.fromRawError({
    required dio.DioExceptionType type,
    Response? response,
  }) {
    switch (type) {
      case dio.DioExceptionType.connectionTimeout:
        return ConnectionError(
          type: ConnectionErrorType.connectionTimeout,
          response: response,
        );
      case dio.DioExceptionType.sendTimeout:
        return ConnectionError(
          type: ConnectionErrorType.sendTimeout,
          response: response,
        );
      case dio.DioExceptionType.receiveTimeout:
        return ConnectionError(
          type: ConnectionErrorType.receiveTimeout,
          response: response,
        );
      case dio.DioExceptionType.badCertificate:
        return ConnectionError(
          type: ConnectionErrorType.badCertificate,
          response: response,
        );
      case dio.DioExceptionType.badResponse:
        return ConnectionError(
          type: ConnectionErrorType.badResponse,
          response: response,
        );
      case dio.DioExceptionType.cancel:
        return ConnectionError(
          type: ConnectionErrorType.cancel,
          response: response,
        );
      case dio.DioExceptionType.connectionError:
        return ConnectionError(
          type: ConnectionErrorType.connectionError,
          response: response,
        );
      case dio.DioExceptionType.unknown:
        return ConnectionError(
          type: ConnectionErrorType.unknown,
          response: response,
        );
    }
  }
}

enum AppErrorPageErrorType { notFound, retry }
