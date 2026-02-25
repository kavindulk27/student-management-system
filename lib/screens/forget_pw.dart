import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:student_m_system/components/text_field.dart';

class Forget_pw_page extends StatefulWidget {
  const Forget_pw_page({super.key});

  @override
  State<Forget_pw_page> createState() => _Forget_pw_pageState();
}

class _Forget_pw_pageState extends State<Forget_pw_page> {
  final emailControllar = TextEditingController();

  @override
  void dispose(){
    emailControllar.dispose();
    super.dispose();
  }

  Future PasswordReset() async{
    try{
       await FirebaseAuth.instance
    .sendPasswordResetEmail(email:emailControllar.text.trim());
      showDialog(
        context: context,
       builder:(context) {
        return AlertDialog(
          content:Text("Password reset link sent! Check your email"),
        );
       }
       ); 
    
    }on FirebaseAuthException catch (e) {
      print(e);
      showDialog(
        context: context,
       builder:(context) {
        return AlertDialog(
          content:Text(e.message.toString()),
        );
       }
       ); 
    }
   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.amber,
        elevation: 0,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          Text(
            'Enter your Email and we will send you a password reset link',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
        ),
        SizedBox(height: 10),
        //email textfield
        Padding(padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: text_field(
                controller:emailControllar,
                hintText: 'Enter the Email',
                obscureText: false,
                filled: true,
              ),
        ),
        SizedBox(height:10),
        MaterialButton(onPressed: () {},
        child: Text('Reset Password'),
        color: Colors.grey[300],
        ),
        ],
      ),
    );
  }
}