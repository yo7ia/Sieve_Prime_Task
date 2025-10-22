import 'dart:math';

import 'package:prime_sieve_task/core/constants/app_strings.dart';

import '../../../core/utils/secure_storage.dart';

class AuthRepository {
  final _storage = StorageService();

  static const mockUsername = 'Yehia';
  static const mockPassword = 'Yehi@1234';
  static const _chars =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

  Future<String> login({
    required String username,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    if (username == mockUsername && password == mockPassword) {
      final token = _generateToken();
      await _storage.setAuthToken(token);
      return token;
    }
    throw AuthException(AppStrings.invalidCredentials);
  }

  Future<void> logout() => _storage.deleteAuthToken();

  Future<bool> hasToken() async =>
      (await _storage.getAuthToken())?.isNotEmpty ?? false;

  Future<String?> getToken() => _storage.getAuthToken();

  String _generateToken() {
    final r = Random();
    return List.generate(40, (_) => _chars[r.nextInt(_chars.length)]).join();
  }
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => 'AuthException: $message';
}
