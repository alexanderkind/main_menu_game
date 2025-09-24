import 'dart:async';

import 'package:game_main_menu/domain/entities/car/car.dart';
import 'package:game_main_menu/domain/entities/car_events/car_event.dart';
import 'package:game_main_menu/domain/repositories/cars_repository.dart';

class CarsRepositoryImpl implements CarsRepository {
  final _eventsStream = StreamController<CarEvent>();

  @override
  Stream<CarEvent> get eventsStream => _eventsStream.stream;

  @override
  Future<List<Car>> getAllCars() async {
    await Future.delayed(Duration(seconds: 2));

    return [
      Car(
        id: 1,
        imageName: 'assets/images/car_render_1.png',
        number: 'а123аа',
        region: '777',
        country: 'RU',
        mileage: 1000,
        fuel: 22,
        status: 1,
        price: 50000,
        leftTime: 10,
        model: 'Bentley Continental Flying Spur W12 Mulliner 1',
      ),
      Car(
        id: 2,
        imageName: 'assets/images/car_render_2.png',
        number: '1234аа',
        region: '7',
        country: 'BY',
        mileage: 2000,
        fuel: 1,
        status: 0,
        price: 120000,
        leftTime: -1,
        model: 'Bentley Continental Flying Spur W12 Mulliner 2',
      ),
      Car(
        id: 3,
        imageName: 'assets/images/car_render_1.png',
        number: '123аа',
        region: '02',
        country: 'KZ',
        mileage: 5000,
        fuel: 4,
        status: 1,
        price: 190000,
        leftTime: -1,
        model: 'Bentley Continental Flying Spur W12 Mulliner 3',
      ),
      Car(
        id: 4,
        imageName: 'assets/images/car_render_1.png',
        number: 'аа1234',
        region: 'aa',
        country: 'UA',
        mileage: 400,
        fuel: 24,
        status: 1,
        price: 100000,
        leftTime: 10,
        model: 'Bentley Continental Flying Spur W12 Mulliner 4',
      ),
      Car(
        id: 5,
        imageName: 'assets/images/car_render_2.png',
        number: 'neg0150',
        region: 'sp',
        country: 'BR',
        mileage: 11000,
        fuel: 11,
        status: 1,
        price: 10000,
        leftTime: 10,
        model: 'Bentley Continental Flying Spur W12 Mulliner 5',
      ),
      Car(
        id: 6,
        imageName: 'assets/images/car_render_2.png',
        number: '',
        region: '',
        country: '',
        mileage: 111111,
        fuel: 14,
        status: 1,
        price: 10000,
        leftTime: 10,
        model: 'Bentley Continental Flying Spur W12 Mulliner 6',
      ),
    ];
  }

  @override
  Future<int> getFreeSlots() async {
    return 10;
  }

  @override
  Future<void> addToFamily(int id) async {
    // TODO: implement addToFamily
  }

  @override
  Future<void> changeStatus(int id) async {
    // TODO: implement changeStatus
  }

  @override
  Future<void> park(int id) async {
    // TODO: implement park
  }

  @override
  Future<void> sellToGovernment(int id) async {
    // TODO: implement sellToGovernment
  }

  @override
  Future<void> showLocation(int id) async {
    // TODO: implement showLocation
  }

  @override
  Future<void> showRegistrationDocument(int id) async {
    // TODO: implement showRegistrationDocument
  }

  Future<void> dispose() async {
    await _eventsStream.close();
  }
}
