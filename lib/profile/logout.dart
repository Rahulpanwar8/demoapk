import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:demoapk/screens/login_screen.dart';

Future<void> logout(BuildContext context) async {
  // Sign out from Firebase to invalidate auth session server-side
  await FirebaseAuth.instance.signOut();

  // Clear any locally persisted flags (legacy) for safety
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.clear();

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => LoginScreen()),
    (route) => false,
  );
}
