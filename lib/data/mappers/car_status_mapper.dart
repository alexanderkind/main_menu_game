import 'package:game_main_menu/domain/entities/car/car.dart';

class CarStatusMapper {
  static CarStatusType fromId(int id) => id == 0 ? CarStatusType.unloaded : CarStatusType.uploaded;
}
