import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/domain/entities/car/car.dart';
import 'package:game_main_menu/generated/assets.gen.dart';

// TODO(ak): Немного доработал, но основа осталась та же, желательно переписать
class CarLicencePlateItem extends HookWidget {
  final String number;
  final String region;
  final String country;

  const CarLicencePlateItem({
    super.key,
    required this.number,
    required this.region,
    required this.country,
  });

  CarLicencePlateItem.fromCar({super.key, required Car car})
    : number = car.number,
      region = car.region,
      country = car.country;

  @override
  Widget build(BuildContext context) {
    final number = this.number.toUpperCase();
    final region = this.region.toUpperCase();
    final country = this.country.toUpperCase();

    if (number.isEmpty || region.isEmpty || country.isEmpty) {
      return SizedBox(
        width: 74.sMin,
        height: 16.sMin,
        child: Stack(
          children: [
            Positioned.fill(
              child: Assets.images.licencePlates.plateNoNumber.image(fit: BoxFit.fill),
            ),
            Center(
              child: Text(
                'Нет номера'.toUpperCase(),
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.7.sMin,
                  height: .94,
                  color: Color(0xFF010101),
                  fontSize: 7.sMin,
                ),
              ),
            ),
          ],
        ),
      );
    }

    switch (country.toUpperCase()) {
      case 'BY':
        return SizedBox(
          width: 74.sMin,
          height: 16.sMin,
          child: Stack(
            children: [
              Positioned.fill(child: Assets.images.licencePlates.plateBy.image(fit: BoxFit.fill)),
              Positioned(
                left: 17.sMin,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    "$number-$region",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2.sMin,
                      height: .94,
                      color: Color(0xFF010101),
                      fontSize: 12.sMin,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      case 'KZ':
        return SizedBox(
          width: 74.sMin,
          height: 16.sMin,
          child: Stack(
            children: [
              Positioned.fill(child: Assets.images.licencePlates.plateKz.image(fit: BoxFit.fill)),
              Positioned(
                left: 13.sMin,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    number,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2.sMin,
                      height: .94,
                      color: Color(0xFF010101),
                      fontSize: 12.sMin,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 4.sMin,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    region,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2.sMin,
                      height: .94,
                      color: Color(0xFF010101),
                      fontSize: 12.sMin,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      case 'UA':
        return SizedBox(
          width: 74.sMin,
          height: 16.sMin,
          child: Stack(
            children: [
              Positioned.fill(child: Assets.images.licencePlates.plateUa.image(fit: BoxFit.fill)),
              Positioned(
                left: 15.sMin,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    "$number$region",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2.sMin,
                      height: .94,
                      color: Color(0xFF010101),
                      fontSize: 12.sMin,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      case 'BR':
        return SizedBox(
          width: 74.sMin,
          height: 16.sMin,
          child: Stack(
            children: [
              Positioned.fill(child: Assets.images.licencePlates.plateBr.image(fit: BoxFit.fill)),
              Positioned(
                left: 10.sMin,
                top: 4.sMin,
                child: Text(
                  number,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.2.sMin,
                    height: .94,
                    color: Color(0xFF010101),
                    fontSize: 12.sMin,
                  ),
                ),
              ),
            ],
          ),
        );
      default:
        return SizedBox(
          width: 74.sMin,
          height: 16.sMin,
          child: Stack(
            children: [
              Positioned.fill(child: Assets.images.licencePlates.plateRu.image(fit: BoxFit.fill)),
              Positioned(
                left: 8.sMin,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    number,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2.sMin,
                      height: .94,
                      color: Color(0xFF010101),
                      fontSize: 12.sMin,
                    ),
                  ),
                ),
              ),
              Positioned(
                width: 19.sMin,
                height: 12.sMin,
                right: 0,
                bottom: 3.sMin,
                child: Center(
                  child: Text(
                    region,
                    style: TextStyle(
                      letterSpacing: 0.4.sMin,
                      height: .94,
                      fontWeight: FontWeight.w500,
                      fontSize: 8.sMin,
                      color: Color(0xFF010101),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }
}
