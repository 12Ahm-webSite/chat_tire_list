import '../models/user_model.dart';
import 'package:uuid/uuid.dart';

class AuthRepository {
  final List<UserModel> _users = [];
  final _uuid = const Uuid();

  UserModel register(String name, String email) {
    final user = UserModel(
      id: _uuid.v4(),
      name: name,
      email: email,
    );
    _users.add(user);
    return user;
  }

  UserModel? login(String email) {
    return _users.firstWhere(
      (u) => u.email == email,
      orElse: () => throw Exception("User not found"),
    );
  }
}
