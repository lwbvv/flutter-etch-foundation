import 'package:flutter/material.dart';

import '../../../essential/index.dart';

// Todo: 클래스 이름과 배너에 합칠지 고민
// 외부에서 계속 주입 받는 값에 따라 alpha값과 텍스트가 변하는 위젯
// 배너에 사용하려고 만들었다가 조금 더 범용적으로 만들면 쓸 데가 있을까하고 빼놨는데,
// 사용처가 딱히 없는 것 같으면 그냥 배너랑 합쳐버리는게 나을 듯
class AlphaText extends StatelessWidget {
  final List<String> textList;
  final ValueNotifier<double> valueNotifier;
  final Function(double value)? calcAlpha;
  final TextStyle style;

  const AlphaText({
    super.key,
    this.calcAlpha,
    required this.valueNotifier,
    required this.textList,
    required this.style,
  });

  // 화면이 절반 정도 넘어가면 없어지고 다음 아이템이 보이기 시작하는 로직
  double _alpha(double value) {
    if (calcAlpha != null) {
      return calcAlpha!(value);
    } else {
      return (1 - (value.remainder(1) * 2)).abs();
    }
  }

  String _text(double value) {
    return textList.safeIndex(value.round()) ?? textList.firstOrNull ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: valueNotifier,
      builder: (context, value, _) {
        return Opacity(
          opacity: _alpha(value),
          child: Text(
            _text(value),
            maxLines: 1,
            overflow: TextOverflow.fade,
            style: style,
          ),
        );
      },
    );
  }
}