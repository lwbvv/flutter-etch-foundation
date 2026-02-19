import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/data_analytics/analytics_event_sender.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/data_analytics/analytics_manager.dart';

/// 테스트용 mock AnalyticsEventSender
class _MockSender implements AnalyticsEventSender {
  final List<String> loggedEvents = [];
  final List<String> screenViews = [];
  String? userId;
  final Map<String, String> userProperties = {};
  bool throwOnNext = false;

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    if (throwOnNext) throw Exception('sender error');
    loggedEvents.add(name);
  }

  @override
  Future<void> logScreenView({
    String? screenClass,
    String? screenName,
    Map<String, Object>? parameters,
  }) async {
    screenViews.add(screenName ?? '');
  }

  @override
  Future<void> setUserId(String id) async {
    userId = id;
  }

  @override
  Future<void> resetUserId() async {
    userId = null;
  }

  @override
  Future<void> setUserProperty(String name, String value) async {
    userProperties[name] = value;
  }

  @override
  Future<void> logShare({
    required String contentType,
    required String itemId,
    required String method,
    Map<String, Object>? parameters,
  }) async {
    loggedEvents.add('share:$contentType:$itemId:$method');
  }
}

/// DataAnalyticsManager는 abstract이므로 테스트용 서브클래스 생성
class _TestAnalyticsManager extends DataAnalyticsManager {
  _TestAnalyticsManager({required super.eventSenderList});

  Future<List<void>> testLogEvent(String name, {Map<String, Object>? parameters}) {
    return logEvent(name, parameters: parameters);
  }
}

void main() {
  group('DataAnalyticsManager', () {
    late _MockSender sender1;
    late _MockSender sender2;
    late _TestAnalyticsManager manager;

    setUp(() {
      sender1 = _MockSender();
      sender2 = _MockSender();
      manager = _TestAnalyticsManager(eventSenderList: [sender1, sender2]);
    });

    group('logScreenView', () {
      test('모든 sender에게 화면 이름을 전달한다', () async {
        await manager.logScreenView(screenName: 'HomePage');

        expect(sender1.screenViews, contains('HomePage'));
        expect(sender2.screenViews, contains('HomePage'));
      });

      test('screenName이 null이어도 동작한다', () async {
        expect(
          () => manager.logScreenView(screenName: null),
          returnsNormally,
        );
      });
    });

    group('setUserId', () {
      test('모든 sender에게 userId를 설정한다', () async {
        await manager.setUserId('user-123');

        expect(sender1.userId, 'user-123');
        expect(sender2.userId, 'user-123');
      });
    });

    group('resetUserId', () {
      test('모든 sender의 userId를 초기화한다', () async {
        await manager.setUserId('user-456');
        await manager.resetUserId();

        expect(sender1.userId, null);
        expect(sender2.userId, null);
      });
    });

    group('setUserProperty', () {
      test('모든 sender에게 userProperty를 설정한다', () async {
        await manager.setUserProperty(name: 'plan_type', value: 'premium');

        expect(sender1.userProperties['plan_type'], 'premium');
        expect(sender2.userProperties['plan_type'], 'premium');
      });
    });

    group('logShareSuccess', () {
      test('모든 sender에게 share 이벤트를 전달한다', () async {
        await manager.logShareSuccess(
          contentType: ShareContentType.picture,
          itemId: 'item-001',
          method: 'kakao',
        );

        expect(sender1.loggedEvents, contains('share:picture:item-001:kakao'));
        expect(sender2.loggedEvents, contains('share:picture:item-001:kakao'));
      });
    });

    group('logShareDismiss', () {
      test('share_dismissed 이벤트를 모든 sender에게 전달한다', () async {
        await manager.logShareDismiss(
          contentType: ShareContentType.link,
          itemId: 'item-002',
        );

        expect(sender1.loggedEvents, contains('share_dismissed'));
        expect(sender2.loggedEvents, contains('share_dismissed'));
      });
    });

    group('logEvent (protected)', () {
      test('testLogEvent를 통해 모든 sender에게 이벤트를 전달한다', () async {
        await manager.testLogEvent('custom_event', parameters: {'key': 'value'});

        expect(sender1.loggedEvents, contains('custom_event'));
        expect(sender2.loggedEvents, contains('custom_event'));
      });
    });

    group('sender 에러 처리', () {
      test('한 sender가 에러를 던져도 다른 sender에게 이벤트를 전달한다', () async {
        sender1.throwOnNext = true;

        await manager.testLogEvent('resilient_event');

        // sender1은 실패, sender2는 성공
        expect(sender1.loggedEvents, isEmpty);
        expect(sender2.loggedEvents, contains('resilient_event'));
      });
    });

    group('sender 없음', () {
      test('sender가 없어도 에러가 발생하지 않는다', () async {
        final emptyManager = _TestAnalyticsManager(eventSenderList: []);
        expect(
          () => emptyManager.logScreenView(screenName: 'test'),
          returnsNormally,
        );
      });
    });

    group('ShareContentType', () {
      test('rawValue에서 생성할 수 있다', () {
        expect(ShareContentType.fromRawValue('picture'), ShareContentType.picture);
        expect(ShareContentType.fromRawValue('video'), ShareContentType.video);
        expect(ShareContentType.fromRawValue('link'), ShareContentType.link);
      });

      test('알 수 없는 rawValue는 undefined를 반환한다', () {
        expect(ShareContentType.fromRawValue('unknown'), ShareContentType.undefined);
      });

      test('모든 타입의 rawValue가 올바르다', () {
        expect(ShareContentType.picture.rawValue, 'picture');
        expect(ShareContentType.video.rawValue, 'video');
        expect(ShareContentType.link.rawValue, 'link');
        expect(ShareContentType.undefined.rawValue, 'undefined');
      });
    });
  });
}
