import 'package:flutter/material.dart';
import 'package:game_main_menu/core/utils/extensions/context_localization.dart';
import 'package:game_main_menu/core/utils/screen/size_extension.dart';
import 'package:game_main_menu/domain/services/garage_service/garage_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomeTitle extends HookConsumerWidget {
  const HomeTitle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    MediaQuery.of(context);
    final loc = context.loc;
    final selectedCar = ref.watch(
      garageServiceProvider.select((value) => value.value?.selectedCar),
    );

    return Positioned(
      top: 24.sMin,
      left: 35.sMin,
      right: 330.sMin,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              loc.homePersonalTransport.toUpperCase(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 40.sMin,
                fontWeight: FontWeight.bold,
                height: 0.85,
                letterSpacing: 0,
              ),
            ),
            SizedBox(height: 6.sMin),
            Text(
              selectedCar?.model.toUpperCase() ?? '-',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.sMin,
                fontWeight: FontWeight.w500,
                height: 0.85,
                letterSpacing: 0,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
