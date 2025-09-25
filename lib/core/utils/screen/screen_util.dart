import 'dart:math';
import 'dart:ui';

class ScreenUtil {
  static final _instance = ScreenUtil._();

  static void init({required Size screen, required Size customSize, required double extraScale}) {
    _instance
      ..sh = screen.height / customSize.height * extraScale
      ..sw = screen.width / customSize.width * extraScale;
  }

  ScreenUtil._();

  factory ScreenUtil() => _instance;

  late double sh;
  late double sw;

  double get sMin => min(sh, sw);

  double get sMax => max(sh, sw);

  double scaleMin(num v) => v * sMin;
}
