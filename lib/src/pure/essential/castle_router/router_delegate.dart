// import 'package:flutter/material.dart';
//
// abstract class PageConfiguration {
//
// }
//
// abstract class CastlePage<T> extends Page<T> {
//
// }
//
// // Route 경로 - 네비게이터에 푸쉬 팝되는 녀석
// class CastleRouterDelegate extends RouterDelegate<PageConfiguration> with ChangeNotifier {
//
//   final GlobalKey<NavigatorState> navigatorKey;
//
//   CastleRouterDelegate() : navigatorKey = GlobalKey();
//
//   final List<Page>
//
//   @override
//   Widget build(BuildContext context) {
//     return Navigator(
//       key: navigatorKey,
//       pages: [],
//     );
//   }
//
//   @override
//   Future<bool> popRoute() {
//     // TODO: implement popRoute
//     throw UnimplementedError();
//   }
//
//   @override
//   Future<void> setNewRoutePath(PageConfiguration configuration) {
//     // TODO: implement setNewRoutePath
//     throw UnimplementedError();
//   }
//
//
//
// }