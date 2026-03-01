import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class Register {
  final AuthRepository repo;
  Register(this.repo);

  Future<User> call(String email, String password) =>
      repo.register(email, password);
}
