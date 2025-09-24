import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:game_main_menu/domain/entities/car/car.dart';

part 'car_event.freezed.dart';

@freezed
sealed class CarEvent with _$CarEvent {
  const CarEvent._();

  const factory CarEvent.updateCars({@Default([]) List<Car> cars}) = CarEventUpdateCars;

  const factory CarEvent.updateCarStatus({required int id, required int status}) =
      CarEventUpdateCarStatus;

  const factory CarEvent.deleteCar({required int id}) = CarEventDeleteCar;

  const factory CarEvent.unknown() = CarEventUnknown;
}
