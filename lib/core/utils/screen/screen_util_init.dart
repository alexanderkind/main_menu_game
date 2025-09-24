import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/hooks/use_init_state.dart';
import 'package:game_main_menu/core/utils/screen/screen_util.dart';

class ScreenUtilInit extends HookWidget {
  final Size mobileSize;
  final Size tabletSize;
  final Widget child;

  const ScreenUtilInit({
    super.key,
    required this.mobileSize,
    required this.tabletSize,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final size = mediaQuery.size;
    final orientation = mediaQuery.orientation;

    useInitState(
      initState: () {
        final customSize = mediaQuery.size.shortestSide > 600
            ? switch (orientation) {
                Orientation.landscape => tabletSize,
                Orientation.portrait => tabletSize.flipped,
              }
            : switch (orientation) {
                Orientation.landscape => mobileSize,
                Orientation.portrait => mobileSize.flipped,
              };
        final scale = mediaQuery.size.shortestSide > 600 ? 1.5 : 1.0;

        ScreenUtil.init(screen: size, customSize: customSize, extraScale: scale);

        return null;
      },
      keys: [size, orientation],
    );

    return child;
  }
}
