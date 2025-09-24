import 'package:game_main_menu/domain/entities/user_events/user_event.dart';

abstract interface class UserRepository {
  Stream<UserEvent> get eventsStream;

  /// Получить флаг наличия семьи
  Future<bool> getHasFamily();
}
