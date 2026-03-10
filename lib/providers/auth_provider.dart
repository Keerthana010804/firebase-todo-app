import 'package:firebase_todo_app/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthProvider extends ChangeNotifier {

  final AuthService _authService = AuthService();

  User? user;

  bool get isLoggedIn => user != null;

  AuthProvider() {
    // Initialize user on provider creation
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    user = FirebaseAuth.instance.currentUser;
    notifyListeners();
  }

  // SIGN UP
  Future<bool> signUp(String email, String password) async {

    User? newUser = await _authService.signUp(email, password);

    if (newUser != null) {
      user = newUser;
      notifyListeners();
      return true;
    }

    return false;
  }

  // LOGIN
  Future<bool> login(String email, String password) async {

    User? loggedUser = await _authService.login(email, password);

    if (loggedUser != null) {
      user = loggedUser;
      notifyListeners();
      return true;
    }

    return false;
  }

  // LOGOUT
  Future<void> logout() async {

    await _authService.logout();

    user = null;

    notifyListeners();
  }
}