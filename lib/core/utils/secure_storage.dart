import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const _keyAuthToken = 'auth_token';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> init() async {}

  Future<void> setAuthToken(String token) async {
    await _storage.write(key: _keyAuthToken, value: token);
  }

  Future<String?> getAuthToken() async {
    return _storage.read(key: _keyAuthToken);
  }

  Future<void> deleteAuthToken() async {
    await _storage.delete(key: _keyAuthToken);
  }
}
