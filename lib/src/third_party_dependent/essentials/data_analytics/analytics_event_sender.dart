import 'package:firebase_analytics/firebase_analytics.dart';

abstract class AnalyticsEventSender {
  Future<void> logEvent(String name, {Map<String, Object>? parameters});

  Future<void> logScreenView({
    String? screenClass,
    String? screenName,
    Map<String, Object>? parameters,
  });

  /// 1. Called when logged in.
  Future<void> setUserId(String id);

  /// 2. Called when logged out.
  Future<void> resetUserId();

  /// 3. User properties (eg. plan_type, premium)
  Future<void> setUserProperty(String name, String value);

  Future<void> logShare({
    required String contentType,
    required String itemId,
    required String method,
    Map<String, Object>? parameters,
  });
}

class FirebaseAnalyticsEventSender implements AnalyticsEventSender {
  final FirebaseAnalytics _analytics;

  FirebaseAnalyticsEventSender({required FirebaseAnalytics analytics})
      : _analytics = analytics;

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) {
    return _analytics.logEvent(name: name, parameters: parameters);
  }

  @override
  Future<void> logScreenView({
    String? screenClass,
    String? screenName,
    Map<String, Object>? parameters,
  }) {
    return _analytics.logScreenView(screenName: screenName);
  }

  @override
  Future<void> resetUserId() {
    return _analytics.setUserId(id: null);
  }

  @override
  Future<void> setUserId(String id) {
    return _analytics.setUserId(id: id);
  }

  @override
  Future<void> setUserProperty(String name, String value) {
    return _analytics.setUserProperty(name: name, value: value);
  }

  @override
  Future<void> logShare({
    required String contentType,
    required String itemId,
    required String method,
    Map<String, Object>? parameters,
  }) {
    return _analytics.logShare(
      contentType: contentType,
      itemId: itemId,
      method: method,
      parameters: parameters,
    );
  }
}