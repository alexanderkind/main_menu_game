import 'dart:math';
import 'dart:ui';

class ScreenUtil {
  static final _instance = ScreenUtil._();

  static void init({required Size screen, required Size customSize, required double extraScale}) {
    _instance
      ..sh = screen.height / customSize.height
      ..sw = screen.width / customSize.width
      ..extraScale = extraScale;
  }

  ScreenUtil._();

  factory ScreenUtil() => _instance;

  late double sh;
  late double sw;
  late double extraScale;

  double get sMin => min(sh, sw);

  double get sMax => max(sh, sw);

  double scaleMin(num v) => v * sMin * extraScale;
}
