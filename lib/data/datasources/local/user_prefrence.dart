import 'package:flutter/material.dart';
import 'storage_utility.dart';
import '../../../utils/extensions/extensions.dart';

class UserPreferences {
  final AppLocalStorage _storage = AppLocalStorage.instance();

  // -- Set isFirstTime
  Future<void> setIsFirstTime(bool isFirstTime) async {
    await _storage.writeData('isFirstTime', isFirstTime);
  }

  // -- isFirstTime if Null
  Future<void> setIsFirstTimeIfNull() async {
    await _storage.writeDataIfNull('isFirstTime', true);
  }

  // -- Get isFirstTime
  Future<bool> getIsFirstTime() async {
    return _storage.readData<bool>('isFirstTime') ?? true;
  }

  // -- Set token
  Future<void> setToken(String authToken) async {
    await _storage.writeData('x-auth-token', authToken);
    ("Token Saved --> $authToken").log("Utils Saved Token");
  }

  // -- Get token
  Future<String?> getToken() async {
    return _storage.readData<String>('x-auth-token');
  }

  // -- Remove token
  Future<void> removeToken() async {
    await _storage.removeData('x-auth-token');
  }

  // -- Print token
  Future<void> printToken() async {
    final token = await getToken();
    if (token != null) {
      (token).log("Token");
    }
  }

  // -- Set user-id
  Future<void> setUserId(String id) async {
    await _storage.writeData("user_id", id);
  }

  // -- Get user-id
  Future<String> getUserId() async {
    return _storage.readData<String>("user_id") ?? "";
  }

  // -- Set user
  // Future<void> setUser(UserModel user, BuildContext context) async {
  //   AuthController.instance.setUser(user);
  // }

  // -- Get header
  Future<Map<String, String>> getHeader() async {
    // final String? token = await getToken();

    final String? token =
        '162|qDjqzKT3oI5SvIobYIkKNzeQFlRBxf7KEH9vZioW1baf1dcf';
    if (token == null) return <String, String>{};
    return {
      'Authorization': 'Bearer $token',
      // 'Accept': 'application/json',
    };
  }

  // -- Clear all data
  Future<void> clearAll() async {
    final bool isFirstTime = await getIsFirstTime();
    await _storage.clearAll();
    setIsFirstTime(isFirstTime);
  }
}
