import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/domain/services/garage_service/garage_service.dart';
import 'package:game_main_menu/presentation/widgets/animated_list/animated_list.dart';
import 'package:game_main_menu/presentation/widgets/animated_switcher/custom_animated_switcher.dart';
import 'package:game_main_menu/presentation/widgets/items/car_item.dart';
import 'package:game_main_menu/presentation/widgets/scroll/always_scrollable_bouncing_scroll_physics.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomeListCars extends HookConsumerWidget {
  const HomeListCars({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final safePadding = MediaQuery.of(context).padding;

    final scrollController = useScrollController();

    final bloc = ref.watch(garageServiceProvider.notifier);
    final (cars, selectedCar) = ref.watch(
      garageServiceProvider.select((value) => (value.value?.cars ?? [], value.value?.selectedCar)),
    );

    return Positioned(
      top: 0,
      left: 0,
      bottom: 0,
      child: CustomAnimatedSwitcher.slideFadePreset2(
        child: cars.isNotEmpty
            ? Container(
                width: 154.sMin,
                margin: EdgeInsets.only(left: safePadding.left + 50.sMin),
                child: RawScrollbar(
                  controller: scrollController,
                  radius: Radius.circular(12.sMin),
                  thumbVisibility: true,
                  trackVisibility: false,
                  thickness: 4.sMin,
                  padding: EdgeInsets.only(
                    top: safePadding.top + 110.sMin,
                    right: 164.sMin,
                    bottom: safePadding.bottom + 16.sMin,
                  ),
                  thumbColor: Colors.white.withOpacity(.2),
                  child: CustomAnimatedList(
                    controller: scrollController,
                    physics: AlwaysScrollableBouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      top: safePadding.top + 110.sMin,
                      bottom: safePadding.bottom + 16.sMin,
                      left: 2.sMin,
                      right: 2.sMin,
                    ),
                    animatedItemBuilder: (context, car) {
                      final isSelected = car.id == selectedCar?.id;

                      return Padding(
                        padding: EdgeInsets.only(bottom: 8.sMin),
                        child: CarItem(
                          car: car,
                          isSelected: isSelected,
                          onTap: () => bloc.selectCar(car),
                        ),
                      );
                    },
                    items: cars,
                    areItemsTheSame: (oldItem, newItem) => oldItem.id == newItem.id,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
