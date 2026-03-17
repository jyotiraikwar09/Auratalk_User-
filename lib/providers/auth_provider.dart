// ─────────────────────────────────────────────────────────────────
//  auth_provider.dart  –  Authentication state
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _phoneNumber = '';
  String _userName = '';
  String _preferredLanguage = 'Hindi';

  bool get isLoggedIn => _isLoggedIn;
  String get phoneNumber => _phoneNumber;
  String get userName => _userName;
  String get preferredLanguage => _preferredLanguage;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _phoneNumber = prefs.getString('phoneNumber') ?? '';
    _userName = prefs.getString('userName') ?? '';
    _preferredLanguage = prefs.getString('preferredLanguage') ?? 'Hindi';
    notifyListeners();
  }

  Future<void> setPhone(String phone) async {
    _phoneNumber = phone;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('phoneNumber', phone);
    notifyListeners();
  }

  Future<void> setUserName(String name) async {
    _userName = name;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', name);
    notifyListeners();
  }

  Future<void> setLanguage(String language) async {
    _preferredLanguage = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('preferredLanguage', language);
    notifyListeners();
  }

  Future<void> login() async {
    _isLoggedIn = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _phoneNumber = '';
    _userName = '';
    _preferredLanguage = 'Hindi';
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}
