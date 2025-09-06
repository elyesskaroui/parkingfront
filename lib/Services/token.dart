import 'package:shared_preferences/shared_preferences.dart';

Future<bool> saveToken(String token) async {
  try {
    if (token.isEmpty) {
      print('Warning: Attempting to save empty token');
      return false;
    }
    
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool result = await prefs.setString('token', token);
    return result;
  } catch (e) {
    print('Error saving token: $e');
    return false;
  }
}

Future<String?> getToken() async {
  try {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    return token;
  } catch (e) {
    print('Error getting token: $e');
    return null;
  }
}

Future<bool> clearToken() async {
  try {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool result = await prefs.remove('token');
    return result;
  } catch (e) {
    print('Error clearing token: $e');
    return false;
  }
}

// Alias pour deleteToken (utilisé dans HttpService)
Future<bool> deleteToken() async {
  return await clearToken();
}