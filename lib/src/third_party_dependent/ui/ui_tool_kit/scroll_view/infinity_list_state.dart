import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'infinity_list_state.freezed.dart';

@Freezed(genericArgumentFactories: true)
abstract class InfinityListState<T>
    with _$InfinityListState<T> {
  const InfinityListState._();

  const factory InfinityListState({
    required List<T> items,
    int? currentPageNumber,
    int? nextPageNumber,
  }) = _InfinityListState;

  bool get hasNext => nextPageNumber != null;
}