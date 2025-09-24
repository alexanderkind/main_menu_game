import 'dart:ui';

import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/generated/assets.gen.dart';
import 'package:game_main_menu/generated/colors.gen.dart';
import 'package:game_main_menu/presentation/widgets/buttons/shrink_wrapper.dart';

enum CustomButtonType { transparent, blur, gold }

class CustomButton extends HookWidget {
  static const _defaultApplyIconColor = true;

  const CustomButton.transparent({
    super.key,
    this.iconSvg,
    this.title,
    this.onTap,
    this.applyIconColor = _defaultApplyIconColor,
  }) : type = CustomButtonType.transparent;

  // TODO(ak): Сильная потеря производительности при использовании размытия
  const CustomButton.blur({
    super.key,
    this.iconSvg,
    this.title,
    this.onTap,
    this.applyIconColor = _defaultApplyIconColor,
  }) : type = CustomButtonType.blur;

  const CustomButton.gold({
    super.key,
    this.iconSvg,
    this.title,
    this.onTap,
    this.applyIconColor = _defaultApplyIconColor,
  }) : type = CustomButtonType.gold;

  final SvgGenImage? iconSvg;
  final String? title;
  final CustomButtonType type;
  final VoidCallback? onTap;
  final bool applyIconColor;

  @override
  Widget build(BuildContext context) {
    Widget widget = Padding(
      padding: EdgeInsets.symmetric(horizontal: title != null ? 16.sMin : 13.sMin),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconSvg != null)
            switch (type) {
              CustomButtonType.transparent || CustomButtonType.blur => iconSvg!.svg(
                width: 24.sMin,
                colorFilter: applyIconColor
                    ? ColorFilter.mode(Colors.white.withOpacity(.5), BlendMode.srcIn)
                    : null,
              ),
              CustomButtonType.gold => iconSvg!.svg(
                width: 24.sMin,
                colorFilter: applyIconColor
                    ? ColorFilter.mode(Colors.black, BlendMode.srcIn)
                    : null,
              ),
            },
          if (iconSvg != null && title != null) SizedBox(width: 12.sMin),
          if (title != null)
            Flexible(
              child: switch (type) {
                CustomButtonType.transparent || CustomButtonType.blur => Text(
                  title!.toUpperCase(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sMin,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                CustomButtonType.gold => Text(
                  title!.toUpperCase(),
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20.sMin,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              },
            ),
        ],
      ),
    );

    final smoothBorderRadius = SmoothBorderRadius(cornerRadius: 12.sMin, cornerSmoothing: 1);
    final height = 47.0.sMin;

    widget = switch (type) {
      CustomButtonType.transparent => Container(
        height: height,
        decoration: ShapeDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF28262C).withOpacity(.5), Color(0xFF26232B).withOpacity(.5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: SmoothRectangleBorder(
            borderRadius: smoothBorderRadius,
            side: BorderSide(color: Colors.white.withOpacity(.2), width: 0.4.sMin),
          ),
        ),
        clipBehavior: Clip.hardEdge,
        child: widget,
      ),
      CustomButtonType.blur => Stack(
        fit: StackFit.passthrough,
        children: [
          Positioned.fill(
            child: Container(
              height: height,
              decoration: ShapeDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Colors.white.withOpacity(.05)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: SmoothRectangleBorder(borderRadius: smoothBorderRadius),
              ),

              clipBehavior: Clip.hardEdge,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 9.0.sMin, sigmaY: 9.0.sMin),
                child: SizedBox.expand(),
              ),
            ),
          ),
          Container(
            height: height,
            decoration: ShapeDecoration(
              shape: SmoothRectangleBorder(
                borderRadius: smoothBorderRadius,
                side: BorderSide(color: Colors.white.withOpacity(.2), width: 0.4.sMin),
              ),
            ),
            child: widget,
          ),
        ],
      ),
      CustomButtonType.gold => Container(
        height: height,
        decoration: ShapeDecoration(
          gradient: LinearGradient(
            colors: [ColorName.color1, ColorName.color2],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: SmoothRectangleBorder(borderRadius: smoothBorderRadius),
        ),
        child: widget,
      ),
    };

    return ShrinkWrapper(onTap: onTap, child: widget);
  }
}
