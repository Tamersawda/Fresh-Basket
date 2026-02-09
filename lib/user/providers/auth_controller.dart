import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:groccery_app/user/providers/auth_provider.dart';
import 'package:groccery_app/user/providers/user_role_provider.dart';

final authControllerProvider =
    StateNotifierProvider<AuthController, bool>((ref) {
  return AuthController(ref);
});

class AuthController extends StateNotifier<bool> {
  final Ref ref;

  AuthController(this.ref) : super(false);

  Future<void> login({
    required String email,
    required String password,
    required context,
  }) async {
    state = true;

    try {
      await ref.read(authServiceProvider).loginWithEmail(
            email: email,
            password: password,
            context: context,
          );

      ref.invalidate(authStateProvider);
      ref.invalidate(userRoleProvider);
    } finally {
      state = false;
    }
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required context,
  }) async {
    state = true;

    try {
      await ref.read(authServiceProvider).signUpWithEmail(
            name: name,
            email: email,
            password: password,
            context: context,
          );

      ref.invalidate(authStateProvider);
      ref.invalidate(userRoleProvider);
    } finally {
      state = false;
    }
  }
}
