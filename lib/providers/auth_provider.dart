import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  User? _user;
  bool _isLoggedIn = false;

  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  Future<bool> login(String email, String password) async {
    final result = await _dbHelper.loginUser(email, password);
    if (result != null) {
      _user = User.fromMap(result);
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}
