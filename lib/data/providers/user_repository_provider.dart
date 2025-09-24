import 'package:game_main_menu/data/repositories/user_repository_impl.dart';
import 'package:game_main_menu/domain/repositories/user_repository.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_repository_provider.g.dart';

@riverpod
UserRepository userRepository(Ref ref) {
  final impl = UserRepositoryImpl();

  ref.onDispose(() {
    impl.dispose();
  });

  return impl;
}
