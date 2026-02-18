import 'package:flutter/foundation.dart';

enum LogType { verbose, debug, info, warning, error, critical }

class LogConfig {
  static Set<LogType> get enabledTypes => const {
    LogType.debug,
    LogType.info,
    LogType.warning,
    LogType.error,
  };

  /// [NEW] 클래스/메서드 정보를 출력할지 여부
  /// 성능을 위해 디버깅 시에만 true로 켜는 것을 추천합니다.
  static bool get showCallerInfo => false;

  static String getEmoji(LogType type) {
    switch (type) {
      case LogType.verbose: return '🔍';
      case LogType.debug:   return '🐛';
      case LogType.info:    return '💡';
      case LogType.warning: return '⚠️';
      case LogType.error:   return '🚨';
      case LogType.critical:return '🔥';
    }
  }
}

class Logger {
  Logger._();

  static void v(Object message) => _print(LogType.verbose, message);
  static void d(Object message) => _print(LogType.debug, message);
  static void i(Object message) => _print(LogType.info, message);
  static void w(Object message) => _print(LogType.warning, message);
  static void e(Object message) => _print(LogType.error, message);
  static void c(Object message) => _print(LogType.critical, message);

  static void _print(LogType type, Object message) {
    if (!kDebugMode) return;

    if (LogConfig.enabledTypes.contains(type)) {
      final time = DateTime.now().toString().split(' ').last;
      final emoji = LogConfig.getEmoji(type);
      final label = type.name.toUpperCase().padRight(7);

      // [NEW] 호출 정보 추출
      String caller = "";
      if (LogConfig.showCallerInfo) {
        caller = ' [${_getCallerInfo()}]';
      }

      debugPrint('[$time] $emoji $label$caller | $message');
    }
  }

  /// 스택 트레이스를 분석하여 호출한 클래스와 메서드명을 찾아냅니다.
  static String _getCallerInfo() {
    try {
      final stackTrace = StackTrace.current.toString();
      final lines = stackTrace.split('\n');

      // 프레임 분석:
      // #0 _getCallerInfo
      // #1 _print
      // #2 v/d/i/w/e/c (EtchLog 메서드)
      // #3 실제 호출자 (우리가 찾는 위치)
      if (lines.length > 3) {
        final line = lines[3];

        // 포맷 예시: #3      MyClassName.myMethod (package:app/main.dart:42:12)
        // 클래스와 메서드 부분만 추출하기 위한 정규식
        final match = RegExp(r'#\d+\s+(.+)\s+\(').firstMatch(line);
        if (match != null) {
          final fullName = match.group(1) ?? "";
          // 'MyClassName.myMethod'에서 'MyClassName'만 원하면 .split('.').first 사용
          return fullName.replaceAll('new ', '');
        }
      }
    } catch (_) {
      return "Unknown";
    }
    return "Unknown";
  }
}