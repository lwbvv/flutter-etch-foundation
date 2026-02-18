import 'dart:async';

import 'logger.dart';

class Throttle {
  final Duration duration;
  Timer? _timer;
  bool _canRun = true;

  Throttle(this.duration);

  void call(Function action) {
    if (_canRun) {
      Logger.v('Throttle: fired');
      action();
      _canRun = false;
      _timer = Timer(duration, () {
        _canRun = true;
      });
    } else {
      Logger.v('Throttle: skipped (cooldown ${duration.inMilliseconds}ms)');
    }
  }

  void dispose() {
    _timer?.cancel();
  }
}