import '../intersperse.dart' as core;

extension IntersperseExtensions<T> on Iterable<T> {
  /// Puts [element] between every element in [list].
  ///
  /// Example:
  ///
  ///     final list1 = <int>[].intersperse(2); // [];
  ///     final list2 = [0].intersperse(2); // [0];
  ///     final list3 = [0, 0].intersperse(2); // [0, 2, 0];
  ///
  Iterable<T> intersperse(T element) {
    return core.intersperse(element, this);
  }

  /// Puts [element] between every element in [list] and at the bounds of [list].
  ///
  /// Example:
  ///
  ///     final list1 = <int>[].intersperseOuter(2); // [];
  ///     final list2 = [0].intersperseOuter(2); // [2, 0, 2];
  ///     final list3 = [0, 0].intersperseOuter(2); // [2, 0, 2, 0, 2];
  ///
  Iterable<T> intersperseOuter(T element) {
    return core.intersperseOuter(element, this);
  }

  ///     final list1 = intersperseOuter(2, <int>[]); // [];
  ///     final list2 = intersperseOuter(2, [0]); // [2, 0, 2];
  ///     final list3 = intersperseOuter(2, [0, 0]); // [2, 0, 0, 2];
  Iterable<T> padEnds(T element) {
    return core.padEnds(element, this);
  }

  ///     prepend(2, <int>[]); // [] (빈 리스트는 무시)
  ///     prepend(2, [0]);     // [2, 0]
  ///     prepend(2, [0, 0]);  // [2, 0, 0]
  Iterable<T> prepend(T element) {
    return core.prepend(element, this);
  }

  ///     append(2, <int>[]); // [] (빈 리스트는 무시)
  ///     append(2, [0]);     // [0, 2]
  ///     append(2, [0, 0]);  // [0, 0, 2]
  Iterable<T> append(T element) {
    return core.append(element, this);
  }
}
