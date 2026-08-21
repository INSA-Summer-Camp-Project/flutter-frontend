import '../core/network/api_client.dart';
import '../models/user_model.dart';
import '../core/storage/secure_storage.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final SecureStorage _storage;

  AuthRepository(this._apiClient, this._storage);

  Future<User?> getCurrentUser() async {
    try {
      final response = await _apiClient.dio.get('/api/v1/auth/me');
      if (response.data['success'] == true) {
        return User.fromJson(response.data['data']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<void> register({required String email, required String password, required String role, required String fullName}) async {
    final response = await _apiClient.dio.post('/api/v1/auth/register', data: {
      'email': email,
      'password': password,
      'role': role,
      'fullName': fullName,
    });
    if (response.data['success'] == true) {
      await _storage.saveTokens(
        accessToken: response.data['data']['tokens']['accessToken'],
        refreshToken: response.data['data']['tokens']['refreshToken'],
      );
    } else {
      throw Exception(response.data['error'] ?? 'Registration failed');
    }
  }

  Future<void> logout() async {
    await _storage.clearTokens();
  }
}
