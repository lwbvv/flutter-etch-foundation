import 'dart:async';

class Throttle {
  final Duration duration;
  Timer? _timer;
  bool _canRun = true;

  Throttle(this.duration);

  void call(Function action) {
    if (_canRun) {
      action();
      _canRun = false;
      _timer = Timer(duration, () {
        _canRun = true;
      });
    }
  }

  void dispose() {
    _timer?.cancel();
  }
}