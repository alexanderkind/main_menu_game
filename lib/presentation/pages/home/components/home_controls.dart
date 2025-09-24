import 'package:flutter/material.dart';
import 'package:game_main_menu/core/utils/extensions/context_localization.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/domain/services/garage_service/garage_service.dart';
import 'package:game_main_menu/generated/assets.gen.dart';
import 'package:game_main_menu/presentation/pages/home/components/home_car_info.dart';
import 'package:game_main_menu/presentation/widgets/animated_switcher/custom_animated_switcher.dart';
import 'package:game_main_menu/presentation/widgets/buttons/custom_button.dart';
import 'package:game_main_menu/presentation/widgets/tiles/custom_list_tile.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomeControls extends HookConsumerWidget {
  const HomeControls({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.loc;
    final safePadding = MediaQuery.of(context).padding;
    final onlyRightPadding = EdgeInsets.only(right: safePadding.right + 36.sMin);

    final (selectedCar, freeSlots) = ref.watch(
      garageServiceProvider.select((value) => (value.value?.selectedCar, value.value?.freeSlots)),
    );

    return Positioned(
      left: safePadding.left + 150.sMin,
      top: safePadding.top + 16.sMin,
      right: 0,
      bottom: safePadding.bottom + 16.sMin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          /// Управление авто
          Padding(
            padding: onlyRightPadding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton.transparent(
                  title: loc.homeActionCarManagement,
                  iconSvg: Assets.icons.carBlack,
                  onTap: () {
                    if (selectedCar == null) return;

                    Scaffold.of(context).openEndDrawer();
                  },
                ),
                SizedBox(width: 20.sMin),
                CustomButton.transparent(
                  iconSvg: Assets.icons.closeBlack,
                  onTap: () {
                    // TODO(ak): Настроить
                  },
                ),
              ],
            ),
          ),
          Spacer(),

          /// Информация об автомобиле
          CustomAnimatedSwitcher.slideFadePreset1(
            child: selectedCar != null
                ? Padding(
                    padding: onlyRightPadding,
                    child: HomeCarInfo(car: selectedCar),
                  )
                : null,
          ),
          Spacer(),

          /// Купить слот
          Padding(
            padding: onlyRightPadding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomListTile.l(title: loc.homeNumberOfFreeSlots, value: freeSlots?.toString()),
                CustomButton.gold(
                  iconSvg: Assets.icons.addBlack,
                  title: loc.homeActionBuySlot,
                  onTap: () {
                    // TODO(ak): Настроить
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
