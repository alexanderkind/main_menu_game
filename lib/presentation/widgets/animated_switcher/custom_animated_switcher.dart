import 'package:flutter/cupertino.dart';

class CustomAnimatedSwitcher extends AnimatedSwitcher {
  static const defaultDurationFast = Duration(milliseconds: 167);
  static const defaultDuration = Duration(milliseconds: 300);

  static Widget defaultFadeTransition(Widget child, Animation<double> animation) {
    return FadeTransition(key: child.key, opacity: animation, child: child);
  }

  const CustomAnimatedSwitcher({
    super.key,
    super.child,
    super.duration = defaultDuration,
    super.reverseDuration,
    super.switchInCurve,
    super.switchOutCurve,
    super.transitionBuilder = defaultFadeTransition,
    super.layoutBuilder,
  });

  CustomAnimatedSwitcher.sizeFadePreset({
    Axis axis = Axis.vertical,
    double axisAlignment = 0.0,
    super.key,
    super.child,
    super.duration = defaultDuration,
    super.reverseDuration,
    super.switchInCurve = Curves.easeInOut,
    super.switchOutCurve = Curves.easeInOut,
    super.layoutBuilder,
  }) : super(
         transitionBuilder: (child, animation) {
           return SizeTransition(
             key: child.key,
             sizeFactor: animation,
             axis: axis,
             axisAlignment: axisAlignment,
             child: FadeTransition(opacity: animation, child: child),
           );
         },
       );

  CustomAnimatedSwitcher.slideFadePreset1({
    Offset begin = const Offset(1, 0),
    Offset end = const Offset(0, 0),
    super.key,
    super.child,
    super.duration = defaultDuration,
    super.reverseDuration,
    super.switchInCurve = Curves.easeIn,
    super.switchOutCurve = Curves.easeOut,
    super.layoutBuilder,
  }) : super(
         transitionBuilder: (child, animation) {
           return SlideTransition(
             position: Tween<Offset>(begin: begin, end: end).animate(animation),
             child: FadeTransition(key: child.key, opacity: animation, child: child),
           );
         },
       );

  CustomAnimatedSwitcher.slideFadePreset2({
    Offset begin = const Offset(-1, 0),
    Offset end = const Offset(0, 0),
    super.key,
    super.child,
    super.duration = defaultDuration,
    super.reverseDuration,
    super.switchInCurve = Curves.easeIn,
    super.switchOutCurve = Curves.easeOut,
    super.layoutBuilder,
  }) : super(
         transitionBuilder: (child, animation) {
           return SlideTransition(
             position: Tween<Offset>(begin: begin, end: end).animate(animation),
             child: FadeTransition(key: child.key, opacity: animation, child: child),
           );
         },
       );
}
