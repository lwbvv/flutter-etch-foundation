class Pulse<T> {
  final T _value;
  bool _hasConsume = false;

  T get value {
    _hasConsume = true;
    return _value;
  }

  bool get shouldConsume {
    return !_hasConsume;
  }

  Pulse(T value) : _value = value;

  // copy 생성자
  Pulse.copy(Pulse<T> other)
      : _value = other._value;

  // copyWith 메서드
  Pulse<T> copyWith({T? value}) {
    return Pulse<T>(value ?? _value);
  }

  @override
  bool operator ==(Object other) {
    return _hasConsume;
  }

  @override
  int get hashCode => _value.hashCode ^ _hasConsume.hashCode;
}