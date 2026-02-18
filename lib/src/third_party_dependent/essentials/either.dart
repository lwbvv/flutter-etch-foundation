/// 아래와 같은 캐이스를 방지하고 조금 더 안전하고 명확한 코딩을 위해 적용시킬 예정
/// class A {
///   /// 딥링크 같은걸로 들어올 경우 채워지는 값
///   final String? id;
///
///   /// 전 페이지에서 받아올 수 있는 경우 채워진 값
///   final String? name;
///   final String? email;
/// }
/// 위와 같은 캐이스에서 A 클래스를 호출하는 호출자는 자세한 명세를 보지않으면 어떻게 넘겨야될지
/// 명확하게 알 수 없고 버그가 생길 수 있는 가능성을 열어준다.
sealed class Either<L, R> {
  const Either();

  factory Either.left(L value) => Left(value);
  factory Either.right(R value) => Right(value);
}

final class Left<I, V> extends Either<I, V> {
  const Left(this.value);

  final I value;
}

final class Right<I, V> extends Either<I, V> {
  const Right(this.value);

  final V value;
}

extension EitherX<L, R> on Either<L, R> {
  T when<T>(T Function(L value) left, T Function(R value) right) {
    return switch (this) {
      Left(value: L value) => left(value),
      Right(value: R value) => right(value),
    };
  }
}