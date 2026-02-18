import 'package:flutter/material.dart';

import '../../essential/index.dart';
import 'spoke_loading_indicator.dart';

// Todo: Loading이랑 가이드 같이 dimm이 깔리는 오버레이에 같이 쓰고 싶은데 어떻게 디자인할지 고민해뵈야됨
// 같이 쓸지 쪼개서 쓸지... singleton이 나을지 어떨지 일단은 싱글턴으로 만듦
// 로딩은 화면 탭했을시에 제거가 안 되고 일정 시간이 지나면 제거되는 로직을 넣어야 되는데 함수로 분리할까????

class SingleDimmedOverlay {
  static final instance = SingleDimmedOverlay._();

  SingleDimmedOverlay._();

  OverlayEntry? _entry;

  // 중복으로 insert 되는 것 방지
  final Throttle _throttle = Throttle(Duration(milliseconds: 300));

  void showLoading(BuildContext parentContext) {
    final overlay = Navigator.of(parentContext, rootNavigator: true).overlay;
    show(
      parentContext,
      overlay: overlay,
      dimmedColor: Colors.transparent,
      removeOnDimmedTap: false,
      builder: (context) {
        return Center(child: SpokeLoadingIndicator());
      },
    );
  }

  void show(
    BuildContext parentContext, {
    OverlayState? overlay,
    Color? dimmedColor,
    GestureTapCallback? onDimmedTap,
    bool removeOnDimmedTap = true,
    required WidgetBuilder builder,
    Function(OverlayEntry entry)? onComplete,
  }) {
    _throttle.call(() {
      if (_entry != null || (_entry?.mounted ?? false)) {
        remove();
      }

      _entry = OverlayEntry(
        builder: (context) {
          return Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                onDimmedTap?.call();
                if (removeOnDimmedTap) {
                  remove();
                }
              },
              child: Container(
                color: dimmedColor ?? Colors.black.withValues(alpha: 0.4),
                child: builder(context),
              ),
            ),
          );
        },
      );

      if (_entry != null) {
        (overlay ?? Overlay.of(parentContext)).insert(_entry!);
        onComplete?.call(_entry!);
      }
    });
  }

  void remove() {
    if (_entry?.mounted == null) {
      return;
    }
    if (_entry!.mounted) {
      _entry?.remove();
      _entry = null;
    }
  }
}
