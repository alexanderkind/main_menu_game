import 'dart:async';

import 'package:game_main_menu/data/providers/cars_repository_provider.dart';
import 'package:game_main_menu/domain/entities/car/car.dart';
import 'package:game_main_menu/domain/entities/car_events/car_event.dart';
import 'package:game_main_menu/domain/repositories/cars_repository.dart';
import 'package:game_main_menu/domain/services/garage_service/garage_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'garage_service.g.dart';

@riverpod
class GarageService extends _$GarageService {
  var _data = GarageData();
  StreamSubscription<CarEvent>? _subs;

  CarsRepository get _cars => ref.read(carsRepositoryProvider);

  @override
  AsyncValue<GarageData> build() {
    _init();

    return AsyncValue.loading();
  }

  Future<void> _init() async {
    _subs = _cars.eventsStream.listen((event) {
      switch (event) {
        case CarEventUpdateCars():
          _setCars(event.cars);
          state = AsyncValue.data(_data);
          break;
        case CarEventDeleteCar():
          _deleteCarById(event.id);
          state = AsyncValue.data(_data);
          break;
        case CarEventUpdateCarStatus():
          _updateCarStatusById(event.id, event.status);
          state = AsyncValue.data(_data);
          break;
        default:
          break;
      }
    });

    ref.onDispose(() {
      _subs?.cancel();
    });

    try {
      final cars = await _cars.getAllCars();
      _setCars(cars);

      final freeSlots = await _cars.getFreeSlots();
      _data = _data.copyWith(freeSlots: freeSlots);

      state = AsyncValue.data(_data);
    } catch (e) {
      // TODO(ak): Обработать
    }
  }

  /// Выбрать машину
  void selectCar(Car car) {
    _data = _data.copyWith(selectedCarId: car.id);

    state = AsyncData(_data);
  }

  /// Показать ПТС
  Future<void> showRegistrationDocument() async {
    if (_data.selectedCarId == null) return;

    try {
      await _cars.showRegistrationDocument(_data.selectedCarId!);

      // TODO(ak): Для демонстрации
      _setCars(await _cars.getAllCars());
      state = AsyncData(_data);
    } catch (e) {
      // TODO(ak): Обработать
    }
  }

  /// Изменить статус машины
  Future<void> changeStatus() async {
    if (_data.selectedCarId == null) return;

    try {
      await _cars.changeStatus(_data.selectedCarId!);

      // TODO(ak): Для демонстрации
      _updateCarStatusById(_data.selectedCarId!, _data.selectedCar!.status > 0 ? 0 : 1);
      state = AsyncData(_data);
    } catch (e) {
      // TODO(ak): Обработать
    }
  }

  /// Отметить на карте
  Future<void> showLocation() async {
    if (_data.selectedCarId == null) return;

    try {
      await _cars.showLocation(_data.selectedCarId!);
    } catch (e) {
      // TODO(ak): Обработать
    }
  }

  /// Продать гос-ву
  Future<void> sellToGovernment() async {
    if (_data.selectedCarId == null) return;

    try {
      await _cars.sellToGovernment(_data.selectedCarId!);
    } catch (e) {
      // TODO(ak): Обработать
    }

    // TODO(ak): Для демонстрации
    _deleteCarById(_data.selectedCarId!);
    state = AsyncData(_data);
  }

  /// Добавить в семью
  Future<void> addToFamily() async {
    if (_data.selectedCarId == null) return;

    try {
      await _cars.addToFamily(_data.selectedCarId!);
    } catch (e) {
      // TODO(ak): Обработать
    }
  }

  void _setCars(List<Car> cars) {
    final selectedCarId = _data.selectedCarId;
    final newSelectedCar = cars.where((c) => c.id == selectedCarId).firstOrNull ?? cars.firstOrNull;

    _data = _data.copyWith(cars: cars, selectedCarId: newSelectedCar?.id);
  }

  void _deleteCarById(int id) {
    final car = _data.cars.where((c) => c.id == id).firstOrNull;
    if (car == null) return;

    final index = _data.cars.indexOf(car);
    final newCars = _data.cars.toList()..removeAt(index);
    int? newSelectedCarId = _data.selectedCarId;
    if (_data.selectedCarId == id) {
      final possibleIndexes = [index - 1, index];
      for (final i in possibleIndexes) {
        if (i < 0) {
          continue;
        } else if (i >= newCars.length) {
          break;
        }

        newSelectedCarId = newCars[i].id;
        break;
      }
    }

    _data = _data.copyWith(cars: newCars, selectedCarId: newSelectedCarId);
  }

  void _updateCarStatusById(int id, int status) {
    final car = _data.cars.where((c) => c.id == id).firstOrNull;
    if (car == null) return;

    final index = _data.cars.indexOf(car);
    _data = _data.copyWith(
      cars: _data.cars.toList()..setAll(index, [car.copyWith(status: status)]),
    );
  }
}
