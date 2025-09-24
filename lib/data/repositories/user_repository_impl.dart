import 'dart:async';

import 'package:game_main_menu/domain/entities/user_events/user_event.dart';
import 'package:game_main_menu/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final _eventsStream = StreamController<UserEvent>();

  @override
  Stream<UserEvent> get eventsStream => _eventsStream.stream;

  @override
  Future<bool> getHasFamily() async => true;

  Future<void> dispose() async {
    await _eventsStream.close();
  }
}
