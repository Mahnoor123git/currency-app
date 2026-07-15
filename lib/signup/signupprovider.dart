import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project/login/loginpage.dart';
import 'package:project/welcomepage.dart';

class SignupProvider extends ChangeNotifier {
  UserCredential? userCredential;
  bool loading = false;

  void signupValidation({
    required TextEditingController fullname,
    required TextEditingController email,
    required TextEditingController password,
    required BuildContext context
  }) async {
    if (fullname.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Full name cannot be empty!")));
    } else if (email.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Email cannot be empty!")));
    } else if (password.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Password cannot be empty!")));
    } else if (password.text.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Password cannot be less than 8 characters!")));
    } else {
      try {
        loading = true;
        notifyListeners();

        userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email.text,
          password: password.text,
        );

        await FirebaseFirestore.instance.collection("users").doc(userCredential?.user!.uid).set({
          "fullname": fullname.text,
          "email": email.text,
          "password": password.text,
          "userid": userCredential!.user!.uid
        });

        loading = false;
        notifyListeners();

        Navigator.of(context).push(MaterialPageRoute(builder: (context) => LoginPage()));
      } on FirebaseAuthException catch (e) {
        loading = false;
        notifyListeners();

        if (e.code == "weak-password") {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Weak password!")));
        } else if (e.code == "email-already-in-use") {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Email already exists!")));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Error: ${e.message}")));
        }
      } catch (e) {
        loading = false;
        notifyListeners();

        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Error: ${e.toString()}")));
      }
    }
  }
}
