import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_result.freezed.dart';

@Freezed(genericArgumentFactories: true)
abstract class PaginatedResult<T> with _$PaginatedResult<T> {
  const factory PaginatedResult({
    required T data,
    required int currentPage,
    required int? nextPage,
  }) = _PaginatedResult;
}

@freezed
sealed class PagingInformation with _$PagingInformation {
  const PagingInformation._();

  const factory PagingInformation.info({
    required int currentPage,
    required int? nextPage,
  }) = PagingInformationNumber;

  const factory PagingInformation.unLoad() = PagingInformationUnload;
}