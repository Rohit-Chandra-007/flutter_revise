import 'package:flutter_revise/user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

@riverpod
class Auth extends _$Auth {
  @override
  Future<User?> build() async {
    // Initial state: checking if user is already logged in (Mock)
    return null; 
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    
    // Fake API delay
    await Future.delayed(const Duration(seconds: 2));

    try {
      if (email == "test@gmail.com" && password == "123456") {
        final user = User(name: "Rahul Kumar", email: email);
        state = AsyncData(user);
      } else {
        state = AsyncError("Invalid email or password", StackTrace.current);
      }
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(seconds: 1));
    state = const AsyncData(null);
  }
}
