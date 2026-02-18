
import 'logger.dart';

class Profiler {
  static final Map<String, DateTime> _startTimes = {};
  
  static void startTimer(String key) {
    if (_startTimes.containsKey(key)) {
      Logger.w('[PROFILE] Timer $key is already running, overwriting...');
    }
    _startTimes[key] = DateTime.now();
  }
  
  static void endTimer(String key, String label) {
    final startTime = _startTimes[key];
    if (startTime != null) {
      final duration = DateTime.now().difference(startTime);
      Logger.i('[PROFILE] $label: ${duration.inMilliseconds}ms');
      _startTimes.remove(key);
    }
  }
}
