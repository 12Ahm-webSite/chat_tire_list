import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';

class ProfileViewModel extends StateNotifier<UserModel?> {
  final AuthRepository _authRepo;

  ProfileViewModel(this._authRepo) : super(null);

  void setUser(UserModel user) {
    state = user;
  }

  void logout() {
    state = null;
  }
}

final profileViewModelProvider =
    StateNotifierProvider<ProfileViewModel, UserModel?>(
        (ref) => ProfileViewModel(AuthRepository()));
