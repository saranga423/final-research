import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';

class AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSource(this.apiClient);

  Future<void> register(String email, String password) async {
    await apiClient.post(
      ApiConstants.register,
      data: {"email": email, "password": password},
    );
  }

  Future<String> login(String email, String password) async {
    final Response res = await apiClient.post(
      ApiConstants.login,
      data: {"email": email, "password": password},
    );

    final data = res.data;
    final token = data["access_token"];
    if (token == null || token is! String) {
      throw Exception("Invalid login response: access_token missing");
    }
    return token;
  }
}
