import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:game_main_menu/domain/entities/car/car.dart';

part 'garage_state.freezed.dart';

@freezed
abstract class GarageData with _$GarageData {
  const GarageData._();

  const factory GarageData({@Default([]) List<Car> cars, int? selectedCarId, int? freeSlots}) =
      _GarageData;

  Car? get selectedCar => cars.where((e) => e.id == selectedCarId).firstOrNull;
}
