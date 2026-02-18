abstract class IdentifierEquatable<T> {
  final T id;

  IdentifierEquatable({required this.id});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is IdentifierEquatable &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;
}