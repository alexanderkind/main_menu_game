import 'package:flutter/material.dart';
import 'package:game_main_menu/core/utils/extensions/context_localization.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/domain/entities/car/car.dart';
import 'package:game_main_menu/domain/services/garage_service/garage_service.dart';
import 'package:game_main_menu/domain/services/user_service/user_service.dart';
import 'package:game_main_menu/generated/assets.gen.dart';
import 'package:game_main_menu/generated/colors.gen.dart';
import 'package:game_main_menu/presentation/widgets/buttons/custom_button.dart';
import 'package:game_main_menu/presentation/widgets/scroll/always_scrollable_bouncing_scroll_physics.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomeEndDrawer extends HookConsumerWidget {
  const HomeEndDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = context.loc;

    final bloc = ref.watch(garageServiceProvider.notifier);
    final selectedCar = ref.watch(
      garageServiceProvider.select((value) => value.value?.selectedCar),
    );
    final hasFamily = ref.watch(
      userServiceProvider.select((value) => value.value?.hasFamily ?? false),
    );

    ref.listen(garageServiceProvider.select((value) => value.value?.selectedCar), (previous, next) {
      if (next == null) {
        Scaffold.of(context).closeEndDrawer();
      }
    });

    return Drawer(
      width: 314.sMin,
      backgroundColor: ColorName.color6.withOpacity(.95),
      surfaceTintColor: ColorName.color6.withOpacity(.8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SingleChildScrollView(
        physics: AlwaysScrollableBouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: 20.sMin, horizontal: 36.sMin),
        child: Column(
          spacing: 12.sMin,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                selectedCar?.model.toUpperCase() ?? '-',
                style: TextStyle(
                  fontSize: 16.sMin,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            CustomButton.transparent(
              iconSvg: Assets.icons.carWhiteTransparent50,
              title: switch (selectedCar?.statusType) {
                CarStatusType.uploaded => loc.homeActionUnloadCar,
                _ => loc.homeActionUploadCar,
              },
              onTap: bloc.changeStatus,
              applyIconColor: false,
            ),
            CustomButton.transparent(
              iconSvg: Assets.icons.documentWhiteTransparent50,
              title: loc.homeActionShowVehicleRegistrationDocument,
              onTap: bloc.showRegistrationDocument,
              applyIconColor: false,
            ),
            CustomButton.transparent(
              iconSvg: Assets.icons.placeWhiteTransparent50,
              title: loc.homeActionMarkOnMap,
              onTap: bloc.showLocation,
              applyIconColor: false,
            ),
            CustomButton.transparent(
              iconSvg: Assets.icons.saleWhiteTransparent50,
              title: loc.homeActionSellToGovernment,
              onTap: bloc.sellToGovernment,
              applyIconColor: false,
            ),

            /// Кнопка видна при условии, что игрок находится в семье
            if (hasFamily)
              CustomButton.transparent(
                iconSvg: Assets.icons.familyWhiteTransparent50,
                title: loc.homeActionAddToFamily,
                onTap: bloc.addToFamily,
                applyIconColor: false,
              ),
            Center(
              child: CustomButton.transparent(
                iconSvg: Assets.icons.closeBlack,
                onTap: () {
                  Scaffold.of(context).closeEndDrawer();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
