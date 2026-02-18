import 'package:flutter/cupertino.dart';

import '../../../pure/essential/index.dart';

import 'analytics_event_sender.dart';

enum ShareContentType {
  undefined('undefined'),
  picture('picture'),
  video('video'),
  link('link');

  final String rawValue;

  const ShareContentType(this.rawValue);

  factory ShareContentType.fromRawValue(String rawValue) {
    return ShareContentType.values.firstWhere(
      (element) => element.rawValue == rawValue,
      orElse: () => ShareContentType.undefined,
    );
  }
}

abstract class DataAnalyticsManager {
  final List<AnalyticsEventSender> _eventSenderList;

  DataAnalyticsManager({required List<AnalyticsEventSender> eventSenderList})
    : _eventSenderList = eventSenderList;

  Future<List<void>> logScreenView({
    String? screenClass,
    String? screenName,
    Map<String, Object>? parameters,
  }) {
    Logger.i('Analytics.logScreenView: $screenName');
    return _broadcast(
      (sender) => sender.logScreenView(
        screenClass: screenClass,
        screenName: screenName,
        parameters: parameters,
      ),
    );
  }

  Future<List<void>> logShareSuccess({
    required ShareContentType contentType,
    required String itemId,
    required String method,
    Map<String, Object>? parameters,
  }) {
    Logger.i('Analytics.logShareSuccess: ${contentType.rawValue} / $itemId / $method');
    return _broadcast(
      (sender) => sender.logShare(
        contentType: contentType.rawValue,
        itemId: itemId,
        method: method,
        parameters: parameters,
      ),
    );
  }

  Future<List<void>> logShareDismiss({
    required ShareContentType contentType,
    required String itemId,
  }) {
    Logger.d('Analytics.logShareDismiss: ${contentType.rawValue} / $itemId');
    return _broadcast(
      (sender) => sender.logEvent(
        'share_dismissed',
        parameters: {'content_type': contentType.rawValue, 'item_id': itemId},
      ),
    );
  }

  Future<List<void>> resetUserId() {
    Logger.i('Analytics.resetUserId');
    return _broadcast((sender) => sender.resetUserId());
  }

  Future<List<void>> setUserId(String id) {
    Logger.i('Analytics.setUserId: $id');
    return _broadcast((sender) => sender.setUserId(id));
  }

  Future<List<void>> setUserProperty({
    required String name,
    required String value,
  }) {
    Logger.d('Analytics.setUserProperty: $name = $value');
    return _broadcast((sender) => sender.setUserProperty(name, value));
  }

  @protected
  Future<List<void>> logEvent(String name, {Map<String, Object>? parameters}) {
    Logger.d('Analytics.logEvent: $name${parameters != null ? ' $parameters' : ''}');
    return _broadcast(
      (sender) => sender.logEvent(name, parameters: parameters),
    );
  }

  Future<List<void>> _broadcast(
    Future<void> Function(AnalyticsEventSender sender) action,
  ) async {
    final futures = _eventSenderList.map((sender) async {
      try {
        return await action(sender);
      } catch (e, s) {
        Logger.e('Analytics sender ${sender.runtimeType} failed: $e\n$s');
      }
    });

    return await Future.wait(futures);
  }
}
