import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../pure/essential/index.dart';
import 'route.dart';

abstract class SugarNavigator {
  static Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
      BuildContext context, {
        required Widget page,
        Duration duration = const Duration(milliseconds: 300),
      }) {
    Logger.d('Navigator.pushReplacement: ${page.runtimeType}');
    return Navigator.pushReplacement<T, TO>(
      context,
        NoAnimationRoute(
          page: page,
        )
    );
  }
  static Future<T?> pushReplacementFade<T extends Object?, TO extends Object?>(
    BuildContext context, {
    required Widget page,
    Duration duration = const Duration(milliseconds: 300),
  }) {
    Logger.d('Navigator.pushReplacementFade: ${page.runtimeType}');
    return Navigator.pushReplacement<T, TO>(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => page,
        transitionsBuilder: (_, animation, __, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );
          return FadeTransition(opacity: curved, child: child);
        },
        transitionDuration: duration,
      ),
    );
  }

  static Future<T?> pushAndRemoveUntil<T extends Object?>(
    BuildContext context, {
    required Widget page,
    required RoutePredicate predicate,
    Duration duration = const Duration(milliseconds: 300),
  }) {
    Logger.d('Navigator.pushAndRemoveUntil: ${page.runtimeType}');
    return Navigator.pushAndRemoveUntil<T>(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => page,
        transitionsBuilder: (_, animation, __, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );
          return FadeTransition(opacity: curved, child: child);
        },
        transitionDuration: duration,
      ),
      predicate,
    );
  }

  @Deprecated('Deprecated pushV2 사용')
  static Future<T?> push<T>(
    BuildContext context, {
    required Widget page,
    bool isAnimation = true,
    bool isRootNavigator = false,
  }) {
    Logger.d('Navigator.push: ${page.runtimeType}');
    return Navigator.of(context, rootNavigator: isRootNavigator).push<T>(
      isAnimation
          ? CupertinoPageRoute(
            builder: (context) {
              return page;
            },
          )
          : NoAnimationRoute(page: page),
    );
  }

  static Future<T?> pushFade<T extends Object?>(
    BuildContext context, {
    required Widget page,
    Duration duration = const Duration(milliseconds: 300),
  }) {
    Logger.d('Navigator.pushFade: ${page.runtimeType}');
    return Navigator.push<T>(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => page,
        transitionsBuilder: (_, animation, __, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOut,
          );
          return FadeTransition(opacity: curved, child: child);
        },
        transitionDuration: duration,
      ),
    );
  }

  static Future<T?> pushV2<T>(
    BuildContext context, {
    required NamedBuilder builder,
    bool isAnimation = true,
  }) {
    Logger.d('Navigator.pushV2: ${builder.pagePath}');
    final page = builder.build();

    return Navigator.push<T>(
      context,
      isAnimation
          ? CupertinoPageRoute(
            settings: RouteSettings(name: builder.pagePath),
            builder: (context) {
              return page;
            },
          )
          : NoAnimationRoute(
            page: page,
            settings: RouteSettings(name: builder.pagePath),
          ),
    );
  }

  // 밑에서 위로 풀로 띄움
  static Future<T?> present<T>({
    required BuildContext context,
    required Widget page,
    double? height,
    Color? backgroundColor,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      builder: (BuildContext builderContext) {
        final double statusBarHeight =
            PlatformDispatcher.instance.views.first.padding.top /
            PlatformDispatcher.instance.views.first.devicePixelRatio;

        return Column(
          children: [SizedBox(height: statusBarHeight), Expanded(child: page)],
        );
      },
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: backgroundColor,
    );
  }

  static void pop<T>(BuildContext context, [T? result]) {
    Logger.d('Navigator.pop');
    return Navigator.pop(context, result);
  }

  static void popUntil(BuildContext context, RoutePredicate predicate) {
    Logger.d('Navigator.popUntil');
    return Navigator.popUntil(context, predicate);
  }
}
