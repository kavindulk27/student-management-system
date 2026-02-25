import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:student_m_system/auth/login_or_signup.dart';
import 'package:student_m_system/screens/home_screen.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          //user in logged in
          if(snapshot.hasData){
            return const HomePage();
          }

          //user is not logged in
          else{
            return const login_or_signin();
          }
        },
      ),
    );
  }
}