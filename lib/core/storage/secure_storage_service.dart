import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService._();

  static final SecureStorageService instance = SecureStorageService._();

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const String tokenKey = "jwt_token";
  static const String userIdKey = "user_id";
  static const String userNameKey = "user_name";
  static const String phoneNumberKey = "phone_number";
  static const String emailKey = "email";

  Future<void> saveToken(String token) async {
    await _storage.write(key: tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: tokenKey);
  }

  Future<void> saveUserId(int userId) async {
    await _storage.write(key: userIdKey, value: userId.toString());
  }

  Future<int?> getUserId() async {
    final value = await _storage.read(key: userIdKey);

    if (value == null) return null;

    return int.tryParse(value);
  }

  Future<void> saveUserName(String name) async {
    await _storage.write(key: userNameKey, value: name);
  }

  Future<String?> getUserName() async {
    return await _storage.read(key: userNameKey);
  }

  Future<String?> getPhoneNumber() async {
    return await _storage.read(key: phoneNumberKey);
  }

  Future<String?> getEmail() async {
    return await _storage.read(key: emailKey);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }

  Future<bool> hasToken() async {
    return (await getToken()) != null;
  }
}
