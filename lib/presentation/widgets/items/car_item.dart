import 'dart:ui';

import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/domain/entities/car/car.dart';
import 'package:game_main_menu/generated/assets.gen.dart';
import 'package:game_main_menu/generated/colors.gen.dart';
import 'package:game_main_menu/presentation/widgets/buttons/shrink_wrapper.dart';
import 'package:game_main_menu/presentation/widgets/items/car_licence_plate_item.dart';

class CarItem extends HookWidget {
  final Car car;
  final bool isSelected;
  final VoidCallback? onTap;

  const CarItem({super.key, required this.car, required this.isSelected, this.onTap});

  @override
  Widget build(BuildContext context) {
    final smoothBorderRadius = SmoothBorderRadius(cornerRadius: 12.sMin, cornerSmoothing: 1.sMin);

    return ShrinkWrapper(
      onTap: onTap,
      child: Stack(
        children: [
          /// Основное содержание
          Padding(
            padding: EdgeInsets.only(top: 4.sMin, right: 4.sMin),
            child: Stack(
              children: [
                /// Размытие
                Positioned.fill(
                  child: ClipSmoothRect(
                    radius: smoothBorderRadius,
                    child: Container(
                      height: 47.sMin,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.transparent, Colors.white.withOpacity(.05)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      // TODO(ak): Потеря производительности при использовании размытия
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                        child: SizedBox.expand(),
                      ),
                    ),
                  ),
                ),

                /// Оформление контейнера
                Container(
                  width: 150.sMin,
                  height: 111.sMin,
                  decoration: ShapeDecoration(
                    shape: SmoothRectangleBorder(
                      borderRadius: smoothBorderRadius,
                      side: isSelected
                          ? BorderSide(color: ColorName.color7, width: 2.sMin)
                          : BorderSide(color: Colors.white.withOpacity(.2), width: 0.8.sMin),
                      borderAlign: BorderAlign.inside,
                    ),
                    gradient: SweepGradient(
                      colors: [
                        ColorName.color5.withOpacity(.0),
                        ColorName.color5.withOpacity(.2),
                        ColorName.color4,
                        ColorName.color5.withOpacity(.0),
                        Colors.transparent,
                      ],
                      center: Alignment.centerLeft,
                      stops: [.0, .1, .94, .98, 1],
                    ),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [Colors.white.withOpacity(.15), Colors.white.withOpacity(.075)],
                      ),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: Assets.images.speckledBackground.provider(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),

                /// Картинка и название
                Positioned(
                  left: 10.sMin,
                  top: 12.sMin,
                  right: 10.sMin,
                  bottom: 12.sMin,
                  child: Column(
                    children: [
                      Image.asset(car.imageName, width: 106.sMin),
                      SizedBox(height: 3.sMin),
                      Spacer(),
                      Text(
                        car.model.toUpperCase(),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 10.sMin,
                          height: 0,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Сколько осталось времени у временного трнспорта
                Positioned(
                  left: 10.sMin,
                  top: 6.sMin,
                  child: car.isTemporary
                      ? Row(
                          children: [
                            Assets.icons.timerBlack.svg(
                              width: 10.sMin,
                              colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                            ),
                            SizedBox(width: 3.sMin),
                            Text(
                              '${car.leftTime} ч',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10.sMin,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0,
                              ),
                            ),
                          ],
                        )
                      : SizedBox(),
                ),
              ],
            ),
          ),

          /// Номер машины
          Positioned(top: 0, right: 0, child: CarLicencePlateItem.fromCar(car: car)),
        ],
      ),
    );
  }
}
