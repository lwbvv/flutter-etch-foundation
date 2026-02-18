import '../../pure/essential/index.dart';

typedef MessageHandler<T> = void Function(T message);

class EventBroker<K, V> {
  final Map<K, _HandlerWrapper> _handlers = {};

  void register(K key, MessageHandler<V> handler) {
    _handlers[key] = _HandlerWrapper<V>(handler);
  }

  void unregister<T>() {
    _handlers.remove(T);
  }

  void clear() {
    Logger.i('Cleared all handlers');
    _handlers.clear();
  }

  void dispatch(K key, V value) {
    final wrapper = _handlers[key];
    if (wrapper == null) {
      Logger.w('No handler registered for $key');
      return;
    }

    Logger.i('Dispatching $key: $value');
    try {
      wrapper.handler(value);
    } catch (e, s) {
      Logger.e('Error while dispatching $key: $e\n$s');
    }
  }
}

class _HandlerWrapper<T> {
  final void Function(dynamic) handler;

  _HandlerWrapper(MessageHandler<T> handler)
      : handler = ((dynamic data) => handler(data as T));
}