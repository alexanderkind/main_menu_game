import 'package:game_main_menu/domain/entities/car/car.dart';
import 'package:game_main_menu/domain/entities/car_events/car_event.dart';

abstract interface class CarsRepository {
  Stream<CarEvent> get eventsStream;

  /// Получить список всех машин
  Future<List<Car>> getAllCars();

  /// Получить кол-во свободных слотов
  Future<int> getFreeSlots();

  /// Показать ПТС выбранной машины
  /// [id] - идентификатор Т/С
  Future<void> showRegistrationDocument(int id);

  /// Загрузка/выгрузка Т/С
  /// [id] - идентификатор Т/С
  /// [status] - Новый статус автомобиля
  Future<void> changeStatus(int id);

  /// Показать местоположение Т/С
  /// [id] - идентификатор Т/С
  Future<void> showLocation(int id);

  /// Продать Т/С в гос
  /// [id] - идентификатор Т/С
  Future<void> sellToGovernment(int id);

  /// Добавить Т/С в семью
  /// [id] - идентификатор Т/С
  Future<void> addToFamily(int id);

  /// Припарковать Т/С
  /// [id] - идентификатор Т/С
  Future<void> park(int id);
}
