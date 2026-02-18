import 'dart:async';

import 'logger.dart';

class Debounce {
  final Duration delay;
  Timer? _timer;

  Debounce({required this.delay});

  void call(void Function() action) {
    _timer?.cancel();
    Logger.v('Debounce: reset (${delay.inMilliseconds}ms)');
    _timer = Timer(delay, () {
      Logger.v('Debounce: fired');
      action();
    });
  }

  void dispose() {
    _timer?.cancel();
  }
}