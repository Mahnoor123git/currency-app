import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Form key and controllers for password change form
  final GlobalKey<FormState> _passwordChangeFormKey = GlobalKey<FormState>();
  TextEditingController _currentPasswordController = TextEditingController();
  TextEditingController _newPasswordController = TextEditingController();

  // Method to validate current password
  Future<bool> _validateCurrentPassword(String password) async {
    User? user = _auth.currentUser;
    var authCredentials = EmailAuthProvider.credential(
      email: user!.email!,
      password: password,
    );
    try {
      var authResult = await user.reauthenticateWithCredential(authCredentials);
      return authResult.user != null;
    } catch (e) {
      return false;
    }
  }


  void _changePassword() async {
    if (_passwordChangeFormKey.currentState!.validate()) {
      bool isCurrentPasswordValid =
      await _validateCurrentPassword(_currentPasswordController.text);
      if (isCurrentPasswordValid) {
        try {
          User? user = _auth.currentUser;
          await user!.updatePassword(_newPasswordController.text);
          _showSnackbar('Password updated successfully!');
        } catch (e) {
          _showSnackbar('Failed to update password. Please try again.');
        }
      } else {
        _showSnackbar('Current password is incorrect.');
      }
    }
  }


  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Change Password'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _passwordChangeFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  controller: _currentPasswordController,
                  decoration: InputDecoration(
                    labelText: 'Current Password',
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter your current password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _newPasswordController,
                  decoration: InputDecoration(
                    labelText: 'New Password',
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter a new password';
                    } else if (value.length < 6) {
                      return 'Password must be at least 6 characters long';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                MaterialButton(
                  onPressed: _changePassword,
                  child: Text(
                    'Change Password',
                    style: TextStyle(color: Colors.white),
                  ),
                  color: Color(0xFF03193B),
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
