import 'package:flutter/material.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/register.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthController extends ChangeNotifier {
  final Login loginUseCase;
  final Register registerUseCase;
  final AuthRepository repo;

  AuthController({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.repo,
  });

  bool isLoading = false;
  bool isLoggedIn = false;
  String? errorMessage;

  Future<void> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await loginUseCase(email, password);
      isLoggedIn = true;
    } catch (e) {
      errorMessage = e.toString();
      isLoggedIn = false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await registerUseCase(email, password);
      // optional: auto-login after register

      await loginUseCase(email, password);
      isLoggedIn = true;
    } catch (e) {
      errorMessage = e.toString();
      isLoggedIn = false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await repo.logout();
    isLoggedIn = false;
    notifyListeners();
  }
}
