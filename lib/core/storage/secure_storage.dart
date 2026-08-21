import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final _storage = const FlutterSecureStorage();

  Future<void> saveTokens({required String accessToken, required String refreshToken}) async {
    await _storage.write(key: 'servicehub_access_token', value: accessToken);
    await _storage.write(key: 'servicehub_refresh_token', value: refreshToken);
  }

  Future<String?> getAccessToken() => _storage.read(key: 'servicehub_access_token');
  Future<String?> getRefreshToken() => _storage.read(key: 'servicehub_refresh_token');

  Future<void> clearTokens() async {
    await _storage.delete(key: 'servicehub_access_token');
    await _storage.delete(key: 'servicehub_refresh_token');
  }
}
