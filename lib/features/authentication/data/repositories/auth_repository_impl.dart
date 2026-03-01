import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;

  AuthRepositoryImpl({required this.remote, required this.local});

  @override
  Future<User> register(String email, String password) async {
    await remote.register(email, password);
    return User(email: email);
  }

  @override
  Future<String> login(String email, String password) async {
    final token = await remote.login(email, password);
    await local.saveToken(token);
    return token;
  }

  @override
  Future<void> logout() async {
    await local.clearToken();
  }
}
