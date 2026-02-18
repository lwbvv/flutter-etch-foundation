
// Injectable에는 enum의 rawvalue를 넣을 수 없어서 그냥 static 변수로 만들어서 씀
// Todo: 환경 추가시 놓칠 수 있기때문에 Enum으로 바꾸는게 나을 듯
class AppEnvironment {
  // app build config type
  // 네트워크 연결 없이 데이터 받아옴
  static const String fake = 'fake';

  static const List<String> connectedNetwork = [local, dev, stage, qa, prod];
  // 네트워크 연결 O
  static const String local = 'local';
  static const String dev = 'dev'; // Dev
  static const String stage = 'stage';
  static const String qa = 'qa';
  static const String prod = 'prod';

  AppEnvironment._();
}

