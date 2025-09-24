import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/extensions/context_localization.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/domain/entities/car/car.dart';
import 'package:game_main_menu/domain/entities/units.dart';
import 'package:game_main_menu/generated/colors.gen.dart';
import 'package:game_main_menu/presentation/widgets/tiles/custom_list_tile.dart';
import 'package:intl/intl.dart';

class HomeCarInfo extends HookWidget {
  final Car? car;

  const HomeCarInfo({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12.sMin,
      children: [
        CustomListTile.m(
          title: loc.carVehicleMileage,
          value: car?.mileage.toString(),
          unit: loc.abbreviatedUnitTypeName(UnitType.kilometers.name),
        ),
        CustomListTile.m(
          title: loc.carFuelAmount,
          value: car?.fuel.toString(),
          unit: loc.abbreviatedUnitTypeName(UnitType.liters.name),
        ),
        CustomListTile.m(
          title: loc.carStatus,
          value: car != null ? loc.carStatusTypeName(car!.statusType.name) : null,
        ),
        CustomListTile.m(
          title: loc.carPrice,
          value: car?.price.toString(),

          unit: NumberFormat.compactSimpleCurrency(locale: car?.currency.locale).currencySymbol,
          unitStyle: TextStyle(color: ColorName.color3),
        ),
      ],
    );
  }
}
