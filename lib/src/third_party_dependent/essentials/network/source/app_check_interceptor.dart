// import 'package:dio/dio.dart';
// import 'package:third_party/third_party.dart' as third_party;
//
// import 'http_connector.dart';
//
// class AppCheckInterceptor extends Interceptor {
//   @override
//   Future<void> onRequest(
//     RequestOptions options,
//     RequestInterceptorHandler handler,
//   ) async {
//     try {
//       final appCheckToken = await third_party.FirebaseAppCheck.instance.getToken();
//
//       if (appCheckToken != null) {
//         options.headers['X-Firebase-AppCheck'] = appCheckToken;
//       }
//     } catch (e) {
//       // AppCheck가 활성화되지 않았거나 토큰 발급 실패 시 무시
//       // Prod 환경에서만 사용되므로 에러는 로깅만 하고 요청은 계속 진행
//     }
//
//     return handler.next(options);
//   }
// }
