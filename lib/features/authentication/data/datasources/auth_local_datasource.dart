import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/storage_service.dart';

class AuthLocalDataSource {
  final StorageService storage;

  AuthLocalDataSource(this.storage);

  Future<void> saveToken(String token) async {
    await storage.write(AppConstants.userTokenKey, token, secure: true);
  }

  Future<String?> getToken() async {
    final v = await storage.read(AppConstants.userTokenKey, secure: true);
    return v is String ? v : null;
  }

  Future<void> clearToken() async {
    await storage.delete(AppConstants.userTokenKey, secure: true);
  }
}
