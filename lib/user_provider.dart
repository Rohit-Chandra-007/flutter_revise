import 'package:flutter_revise/api_service.dart' as api;
import 'package:flutter_revise/user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_provider.g.dart';

@riverpod
class SelectedUserId extends _$SelectedUserId {
  @override
  int build() => 1;

  void set(int id) => state = id;
}

@riverpod
class UserNotifier extends _$UserNotifier {
  @override
  Future<User> build() async {
    final id = ref.watch(selectedUserIdProvider);
    return api.getUser(id);
  }
}
