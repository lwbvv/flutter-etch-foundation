/// Puts [element] between every element in [list].
///
/// Example:
///
///     final list1 = intersperse(2, <int>[]); // [];
///     final list2 = intersperse(2, [0]); // [0];
///     final list3 = intersperse(2, [0, 0]); // [0, 2, 0];
///
Iterable<T> intersperse<T>(T element, Iterable<T> iterable) sync* {
  final iterator = iterable.iterator;
  if (iterator.moveNext()) {
    yield iterator.current;
    while (iterator.moveNext()) {
      yield element;
      yield iterator.current;
    }
  }
}

/// Puts [element] between every element in [list] and at the bounds of [list].
///
/// Example:
///
///     final list1 = intersperseOuter(2, <int>[]); // [];
///     final list2 = intersperseOuter(2, [0]); // [2, 0, 2];
///     final list3 = intersperseOuter(2, [0, 0]); // [2, 0, 2, 0, 2];
///
Iterable<T> intersperseOuter<T>(T element, Iterable<T> iterable) sync* {
  final iterator = iterable.iterator;
  if (iterable.isNotEmpty) {
    yield element;
  }
  while (iterator.moveNext()) {
    yield iterator.current;
    yield element;
  }
}

///     final list1 = intersperseOuter(2, <int>[]); // [];
///     final list2 = intersperseOuter(2, [0]); // [2, 0, 2];
///     final list3 = intersperseOuter(2, [0, 0]); // [2, 0, 0, 2];

Iterable<T> padEnds<T>(T element, Iterable<T> iterable) sync* {
  if (iterable.isEmpty) return;

  yield element;

  for (final e in iterable) {
    yield e;
  }

  yield element;
}

///     prepend(2, <int>[]); // [] (빈 리스트는 무시)
///     prepend(2, [0]);     // [2, 0]
///     prepend(2, [0, 0]);  // [2, 0, 0]
Iterable<T> prepend<T>(T element, Iterable<T> iterable) sync* {
  if (iterable.isEmpty) return;

  yield element;
  yield* iterable;
}

///     append(2, <int>[]); // [] (빈 리스트는 무시)
///     append(2, [0]);     // [0, 2]
///     append(2, [0, 0]);  // [0, 0, 2]
Iterable<T> append<T>(T element, Iterable<T> iterable) sync* {
  if (iterable.isEmpty) return; // 빈 리스트 체크

  yield* iterable; // 1. 기존 리스트 먼저 다 내보냄
  yield element;   // 2. 마지막에 요소 내보냄
}