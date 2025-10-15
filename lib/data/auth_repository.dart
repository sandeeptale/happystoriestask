import 'package:shared_preferences/shared_preferences.dart';
import 'api_client.dart';
import '../core/constants.dart';
import 'package:dio/dio.dart';
import '../core/api_error.dart';

class AuthRepository {
  final ApiClient _api = ApiClient();

  Future<String> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final lang = prefs.getString(kPrefsLanguage) ?? 'en';
    try {
      final data = await _api.login(email: email, password: password, acceptLanguage: lang);

      // Extract token from common shapes
      String? token;
      if (data['token'] is String) token = data['token'];
      if (token == null && data['data'] is Map && (data['data'] as Map)['token'] is String) {
        token = (data['data'] as Map)['token'] as String;
      }
      if (token == null && data['access_token'] is String) token = data['access_token'];

      if (token == null) {
        // If backend returns a message but no token, surface it
        throw ApiMessageException((data['message'] as String?) ?? 'Login failed');
      }
      await prefs.setString(kPrefsAuthToken, token);
      return token;
    } on DioException catch (e) {
      // Normalize backend error message
      throw ApiMessageException(extractApiMessage(e));
    } catch (e) {
      throw ApiMessageException(extractApiMessage(e));
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(kPrefsAuthToken);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(kPrefsAuthToken)?.isNotEmpty == true;
  }

  Future<void> setLanguage(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(kPrefsLanguage, code);
  }

  Future<String?> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(kPrefsLanguage);
  }
}
