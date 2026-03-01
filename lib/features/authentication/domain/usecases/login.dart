import '../repositories/auth_repository.dart';

class Login {
  final AuthRepository repo;
  Login(this.repo);

  Future<String> call(String email, String password) =>
      repo.login(email, password);
}
