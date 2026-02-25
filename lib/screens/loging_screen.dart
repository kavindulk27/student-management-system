//ignore_for_file: non_constant_identifier_names, prefer_const_constructors, unnecessary_import
//import 'package:cloud_firestore/cloud_firestore.dart';
// ignore_for_file: use_build_context_synchronously, duplicate_ignore

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:student_m_system/components/signin_button.dart';
import 'package:student_m_system/components/square_tile.dart';
import 'package:student_m_system/components/text_field.dart';
import 'package:student_m_system/screens/forget_pw.dart';

class LoginPage extends StatefulWidget {
   final Function()? onTap;
   const LoginPage({super.key, required this.onTap});

   @override
   State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>{   
   //text editing controllers
   final emailControllar = TextEditingController();
   final passwordController = TextEditingController();
   
   //sign user in method
   Future signUserIn() async {
    //show loading circle
    showDialog(
      context: context,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
      );
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailControllar.text.trim(), 
      password: passwordController.text.trim(),
      );

      //pop loading circle
      // ignore: use_build_context_synchronously
      if(context.mounted) Navigator.pop(context);

    } on FirebaseAuthException catch (e) {
      //pop loading circle
      Navigator.pop(context);
      displayMessage(e.code);
    }
   }

   //display a dialog message
   void displayMessage(String message) {
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text(message),
      ),
    );
   }
   @override
   void dispose() {
    emailControllar.dispose();
    passwordController.dispose();
    super.dispose();
   }

   @override
   Widget build(BuildContext context){
    return SafeArea(
      child: Scaffold(
        //backgroundColor:Colors.grey[300],
        
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              HexColor("CB2B93"),
              HexColor("9546C4"),
              HexColor("5E61F4"),
            ],),
          ),
          
          child:Center(
            child:SingleChildScrollView(
            child:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 25),
      
               //logo
                Icon(
                 Icons.lock,
                 size: 50,
                 color: Color.fromARGB(194, 223, 228, 231),
                ),
      
               SizedBox(height: 25),
      
              // welcome back
              Text('Welcome back you HNDIT Galle',
                style: TextStyle(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: 16,
                  ),
              ),
      
              const SizedBox(height: 25),
      
              //Username textfeild
              text_field(
                controller: emailControllar,
                hintText: 'Username',
                obscureText: false,
                filled: true,
              ),
      
              const SizedBox(height: 25),
      
              //Password textfeild
              text_field(
                controller: passwordController,
                hintText: 'Password',
                obscureText: true,
                filled: true,
      
              ),
              
              const SizedBox(height: 10),
      
              //Forget Password
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap:() {
                        Navigator.push(
                          context,
                        MaterialPageRoute(
                          builder: (context){
                          return Forget_pw_page();
                          },
                          ),
                        );
                      },
                      child: Text(
                      'Forget Password',
                      style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                    ),
                    ),
                    
                  ],
                ),
              ),
      
              const SizedBox(height: 25),
          
            // signin button
              signin_button(
                onTap: signUserIn,
                ),
      
                const SizedBox(height: 50),
       
              //or continue with
             Row(
              children: [
                Expanded(
                   child:Divider(
                    thickness: 0.5,
                    color: Colors.grey[400],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child:  Text(
                    'Or Continue With',
                    style: TextStyle(color:Color.fromARGB(255, 255, 255, 255)),
                  ),
                ),
                 Expanded(
                  child:Divider(
                    thickness: 0.5,
                    color: Colors.grey[400],
      
                ),
                ),
              ],
      
             ),
                 
              
            const SizedBox(height: 25),
              
            //google,fb,twitter sign in buttons
            Row(
              
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                SizedBox(width: 25),
      
                //google button
                squareTile(imagePath: 'assets/images/google.png'),
      
                SizedBox(width: 25),
      
                //fb
                squareTile(imagePath: 'assets/images/fb.png'),
      
                SizedBox(width: 25),
      
                //twitter
                squareTile(imagePath: 'assets/images/twitter.png'),
      
                SizedBox(width: 25),
              ],
            ),
            SizedBox(height: 20),
            // register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Not a member? ',
                  style: TextStyle(color: Color.fromARGB(255, 247, 243, 243)),
                ),
                
                const SizedBox(width: 4),
                GestureDetector(
                  onTap:widget.onTap ,             
                  child: const Text(
                  'Register now',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ),
              ],
            ),
      
            ],
            ),
          ),
        ),
      )
      ),
    ); 
   }
}