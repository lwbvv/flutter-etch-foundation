import 'identifier_equatable.dart';

/// P: Parameter, R: Return type
/// 함수를 인자로 넣었을 때 리렌더링을 방지하기위함
class IdentifierFunction<P, R> extends IdentifierEquatable {
  IdentifierFunction({required super.id, required this.function});

  final R Function(P params) function;
}
