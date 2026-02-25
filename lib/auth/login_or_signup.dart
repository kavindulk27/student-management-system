import 'package:flutter/material.dart';
import 'package:student_m_system/screens/loging_screen.dart';
import 'package:student_m_system/screens/signup_screen.dart';

// ignore: camel_case_types
class login_or_signin extends StatefulWidget {
  const login_or_signin({super.key});

  @override
  State<login_or_signin> createState() => _login_or_signinState();
}

// ignore: camel_case_types
class _login_or_signinState extends State<login_or_signin> {
  // initially, show the login screen
  bool showLoginPage = true;

  //toggle between login & register page
  void togglePage() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(showLoginPage) {
      return LoginPage(onTap: togglePage);
    } else {
      return signup_screen(onTap: togglePage);
    }
  
  }
}