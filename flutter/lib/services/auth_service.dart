import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/api_constants.dart';
import '../models/auth_response_model.dart';

class AuthService {
  Future<AuthResponseModel> login(String phone) async {
    final response = await http.post(
      Uri.parse(ApiConstants.login),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phone': phone}),
    );

    if (response.statusCode == 200) {
      return AuthResponseModel.fromJson(jsonDecode(response.body));
    }
    throw Exception(_extractError(response.body));
  }

  Future<AuthResponseModel> verifyPin(String phone, String pin) async {
    final response = await http.post(
      Uri.parse(ApiConstants.verifyPin),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phone': phone, 'pin': pin}),
    );

    if (response.statusCode == 200) {
      final auth = AuthResponseModel.fromJson(jsonDecode(response.body));
      final prefs = await SharedPreferences.getInstance();
      if (auth.token != null) await prefs.setString('om_token', auth.token!);
      if (auth.user != null) {
        await prefs.setString('om_user', jsonEncode(auth.user!.toJson()));
      }
      return auth;
    }
    throw Exception(_extractError(response.body));
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('om_token');
    await prefs.remove('om_user');
  }

  Future<bool> isAuthenticated() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('om_token') != null;
  }

  String _extractError(String body) {
    try {
      final json = jsonDecode(body);
      return json['message'] ?? 'Erreur inconnue';
    } catch (_) {
      return 'Erreur de connexion au serveur';
    }
  }
}
