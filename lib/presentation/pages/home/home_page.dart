import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:game_main_menu/core/utils/hooks/use_init_state.dart';
import 'package:game_main_menu/domain/services/garage_service/garage_service.dart';
import 'package:game_main_menu/generated/assets.gen.dart';
import 'package:game_main_menu/presentation/pages/home/components/home_controls.dart';
import 'package:game_main_menu/presentation/pages/home/components/home_end_drawer.dart';
import 'package:game_main_menu/presentation/pages/home/components/home_list_cars.dart';
import 'package:game_main_menu/presentation/pages/home/components/home_title.dart';
import 'package:game_main_menu/presentation/widgets/progress/custom_circular_progress_indicator.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    MediaQuery.of(context);

    useInitState(
      onBuild: () {
        FlutterNativeSplash.remove();
      },
    );

    return Scaffold(
      endDrawerEnableOpenDragGesture: false,
      endDrawer: HomeEndDrawer(),
      body: Stack(
        children: [
          SizedBox.expand(child: Assets.images.garagePlug.image(fit: BoxFit.cover)),

          /// Список автомобилей
          HomeListCars(),

          /// Заголовок и название транспорта
          HomeTitle(),

          /// Элементы управления и информация об автомобиле
          HomeControls(),

          /// Лоадер
          Positioned.fill(
            child: Consumer(
              builder: (context, ref, _) {
                final isLoading = ref.watch(
                  garageServiceProvider.select((value) => value.isLoading),
                );

                return Center(child: CustomCircularProgressIndicator(enabled: isLoading));
              },
            ),
          ),
        ],
      ),
    );
  }
}
