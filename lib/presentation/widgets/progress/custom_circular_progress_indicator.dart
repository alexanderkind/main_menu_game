import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/presentation/widgets/animated_switcher/custom_animated_switcher.dart';

class CustomCircularProgressIndicator extends HookWidget {
  final bool enabled;

  const CustomCircularProgressIndicator({super.key, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return CustomAnimatedSwitcher(
      child: enabled
          ? CircularProgressIndicator(
              strokeWidth: 4.sMin,
              constraints: BoxConstraints.tight(Size.square(36.sMin)),
            )
          : null,
    );
  }
}
