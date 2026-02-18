import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class RefreshWrapper extends StatelessWidget {
  const RefreshWrapper({
    super.key,
    this.waterDropColor,
    required this.controller,
    this.onRefresh,
    this.hasNext = false,
    this.onLoadMore,
    required this.child,
  });

  final Color? waterDropColor;

  final RefreshController controller;
  final bool hasNext;
  final VoidCallback? onRefresh;
  final VoidCallback? onLoadMore;

  final Widget child; // 리스트뷰만 들어갈 수 있음

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SmartRefresher(
      enablePullDown: onRefresh != null,
      enablePullUp: hasNext,
      header: WaterDropHeader(
        waterDropColor: waterDropColor ?? theme.indicatorColor,
        complete: Container(),
        completeDuration: Duration(milliseconds: 200),
      ),
      footer: CustomFooter(
        builder: (BuildContext context, LoadStatus? mode) {
          switch (mode) {
            case LoadStatus.loading:
              return SizedBox(
                height: 55.0,
                child: Center(child: CircularProgressIndicator()),
              );
            case null:
            case LoadStatus.idle:
            case LoadStatus.canLoading:
            case LoadStatus.noMore:
            case LoadStatus.failed:
              return SizedBox.shrink();
          }
        },
      ),
      controller: controller,
      onRefresh: onRefresh,
      onLoading: onLoadMore,
      child: child,
    );
  }
}
