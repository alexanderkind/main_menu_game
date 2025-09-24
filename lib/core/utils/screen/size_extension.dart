import 'package:game_main_menu/core/utils/screen/screen_util.dart';

extension SizeExtension on num {
  double get sMin => ScreenUtil().scaleMin(this);
}
