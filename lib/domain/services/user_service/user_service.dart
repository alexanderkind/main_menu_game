import 'dart:async';

import 'package:game_main_menu/data/providers/user_repository_provider.dart';
import 'package:game_main_menu/domain/entities/user_events/user_event.dart';
import 'package:game_main_menu/domain/repositories/user_repository.dart';
import 'package:game_main_menu/domain/services/user_service/user_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_service.g.dart';

@Riverpod(keepAlive: true)
class UserService extends _$UserService {
  StreamSubscription<UserEvent>? _subs;

  UserRepository get _userRepository => ref.read(userRepositoryProvider);

  @override
  AsyncValue<UserData> build() {
    _init();

    return AsyncValue.loading();
  }

  Future<void> _init() async {
    _subs = _userRepository.eventsStream.listen((event) {
      switch (event) {
        case UserEventChangeHasFamily():
          state = AsyncValue.data(UserData(hasFamily: event.value));
          break;
      }
    });

    ref.onDispose(() {
      _subs?.cancel();
    });

    try {
      state = AsyncValue.data(UserData(hasFamily: await _userRepository.getHasFamily()));
    } catch (e) {
      // TODO(ak): Обработать
    }
  }
}
