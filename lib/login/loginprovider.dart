import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project/currency/currency_conversion.dart';
import 'package:project/currency/currencylist.dart';

class LoginProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> login({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    if (email.trim().isEmpty || password.trim().isEmpty) {
      _errorMessage = "All fields are required.";
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      _isLoading = false;
      notifyListeners();


      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => CurrencyConversionPage()),
      );
    } on FirebaseAuthException catch (e) {
      _isLoading = false;
      _errorMessage = _handleFirebaseAuthError(e);
      notifyListeners();
    }
  }

  String _handleFirebaseAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'invalid-email':
        return 'Invalid email address.';
      default:
        return 'please fill the valid cridentals';
    }
  }
}
