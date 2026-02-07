import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';

/// StateNotifier لتحكم حالة المستخدم
class AuthViewModel extends StateNotifier<UserModel?> {
  final AuthRepository _authRepo;

  AuthViewModel(this._authRepo) : super(null);

  /// تسجيل مستخدم جديد
  void register(String name, String email) {
    final user = _authRepo.register(name, email);
    state = user;
  }

  /// تسجيل دخول
  void login(String email) {
    try {
      final user = _authRepo.login(email);
      state = user;
    } catch (e) {
      state = null;
      rethrow;
    }
  }

  /// تسجيل خروج
  void logout() {
    state = null;
  }
}

/// Riverpod provider
final authViewModelProvider =
    StateNotifierProvider<AuthViewModel, UserModel?>(
  (ref) => AuthViewModel(AuthRepository()),
);
