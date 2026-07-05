import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? currentUser;
  String? pendingPhone;
  bool loading = false;
  String? error;

  Future<bool> login(String phone) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      pendingPhone = phone;
      await _authService.login(phone);
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      loading = false;
      error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> verifyPin(String pin) async {
    if (pendingPhone == null) return false;
    loading = true;
    error = null;
    notifyListeners();
    try {
      final auth = await _authService.verifyPin(pendingPhone!, pin);
      currentUser = auth.user;
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      loading = false;
      error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('om_user');
    if (userJson != null) {
      currentUser = UserModel.fromJson(jsonDecode(userJson));
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    currentUser = null;
    pendingPhone = null;
    notifyListeners();
  }
}
