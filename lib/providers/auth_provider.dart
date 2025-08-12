import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _email;
  String? _name;
  String? _phone;
  String? _address;

  SharedPreferences? _prefs;

  bool get isLoggedIn => _isLoggedIn;
  String? get email => _email;
  String? get name => _name;
  String? get phone => _phone;
  String? get address => _address;

  Future<void> loadFromPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    _isLoggedIn = _prefs?.getBool('is_logged') ?? false;
    _email = _prefs?.getString('user_email');
    _name = _prefs?.getString('user_name');
    _phone = _prefs?.getString('user_phone');
    _address = _prefs?.getString('user_address');
    notifyListeners();
  }

  // تسجيل دخول تجريبي
  Future<void> login(String email, String password) async {
    await Future.delayed(Duration(milliseconds: 700));
    _isLoggedIn = true;
    _email = email;
    await _prefs?.setBool('is_logged', true);
    await _prefs?.setString('user_email', email);
    notifyListeners();
  }

  // تسجيل جديد مع حفظ كل البيانات
  Future<void> register(
    String name,
    String email,
    String password, {
    String? phone,
    String? address,
  }) async {
    await Future.delayed(Duration(milliseconds: 900));
    _isLoggedIn = true;
    _name = name;
    _email = email;
    _phone = phone;
    _address = address;

    await _prefs?.setBool('is_logged', true);
    await _prefs?.setString('user_name', name);
    await _prefs?.setString('user_email', email);
    if (phone != null) await _prefs?.setString('user_phone', phone);
    if (address != null) await _prefs?.setString('user_address', address);

    notifyListeners();
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _name = null;
    _email = null;
    _phone = null;
    _address = null;

    await _prefs?.setBool('is_logged', false);
    await _prefs?.remove('user_name');
    await _prefs?.remove('user_email');
    await _prefs?.remove('user_phone');
    await _prefs?.remove('user_address');

    notifyListeners();
  }
}
