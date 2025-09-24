import 'package:game_main_menu/data/repositories/cars_repository_impl.dart';
import 'package:game_main_menu/domain/repositories/cars_repository.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cars_repository_provider.g.dart';

@riverpod
CarsRepository carsRepository(Ref ref) {
  final impl = CarsRepositoryImpl();

  ref.onDispose(() {
    impl.dispose();
  });

  return impl;
}
