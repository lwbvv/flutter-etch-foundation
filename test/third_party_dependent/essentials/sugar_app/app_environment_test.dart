import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/sugar_app/app_environment.dart';

void main() {
  group('AppEnvironment', () {
    group('환경 상수', () {
      test('fake 환경 상수가 정의되어 있다', () {
        expect(AppEnvironment.fake, 'fake');
      });

      test('local 환경 상수가 정의되어 있다', () {
        expect(AppEnvironment.local, 'local');
      });

      test('dev 환경 상수가 정의되어 있다', () {
        expect(AppEnvironment.dev, 'dev');
      });

      test('stage 환경 상수가 정의되어 있다', () {
        expect(AppEnvironment.stage, 'stage');
      });

      test('qa 환경 상수가 정의되어 있다', () {
        expect(AppEnvironment.qa, 'qa');
      });

      test('prod 환경 상수가 정의되어 있다', () {
        expect(AppEnvironment.prod, 'prod');
      });
    });

    group('connectedNetwork', () {
      test('connectedNetwork에는 5개의 환경이 포함된다', () {
        expect(AppEnvironment.connectedNetwork.length, 5);
      });

      test('local은 connectedNetwork에 포함된다', () {
        expect(AppEnvironment.connectedNetwork.contains(AppEnvironment.local), true);
      });

      test('dev는 connectedNetwork에 포함된다', () {
        expect(AppEnvironment.connectedNetwork.contains(AppEnvironment.dev), true);
      });

      test('stage는 connectedNetwork에 포함된다', () {
        expect(AppEnvironment.connectedNetwork.contains(AppEnvironment.stage), true);
      });

      test('qa는 connectedNetwork에 포함된다', () {
        expect(AppEnvironment.connectedNetwork.contains(AppEnvironment.qa), true);
      });

      test('prod는 connectedNetwork에 포함된다', () {
        expect(AppEnvironment.connectedNetwork.contains(AppEnvironment.prod), true);
      });

      test('fake는 connectedNetwork에 포함되지 않는다', () {
        expect(AppEnvironment.connectedNetwork.contains(AppEnvironment.fake), false);
      });
    });

    group('네트워크 연결 여부 판별', () {
      test('현재 환경이 네트워크 연결이 필요한지 확인할 수 있다', () {
        final isConnected = (String env) =>
            AppEnvironment.connectedNetwork.contains(env);

        expect(isConnected(AppEnvironment.prod), true);
        expect(isConnected(AppEnvironment.dev), true);
        expect(isConnected(AppEnvironment.fake), false);
      });
    });
  });
}
