// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:student_m_system/components/signup_button.dart';
import 'package:student_m_system/components/text_field.dart';

// ignore: camel_case_types
class signup_screen extends StatefulWidget {
  final Function()? onTap;
   const signup_screen({super.key, required this.onTap});

  @override
  State<signup_screen> createState() => _signup_screenState();
}

// ignore: camel_case_types
class _signup_screenState extends State<signup_screen> {
  // ignore: non_constant_identifier_names
   final UsernameController = TextEditingController();

   final regNumberControllar = TextEditingController();

   final emailControllar = TextEditingController();

   final passwordController = TextEditingController();

   final conPasswordController = TextEditingController();

   //sign user in method
   void signUserUp() async {
    //show loading circle
    showDialog(
      context: context,
        builder: (context) => const Center(
        child: CircularProgressIndicator(),
       ) ,
      );

      //make sure password match
      if(passwordController.text != conPasswordController.text) {
        //pop loading circle
        Navigator.pop(context);
        //show error to user
        displayMessage("Password don't match!");
        return;
      }
      //try creating the user
      try{
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailControllar.text,
          password: passwordController.text,
          );

          //pop loading circle
          if(context.mounted) Navigator.pop(context);
      } on FirebaseAuthException catch (e) {
        //pop loading circle
        Navigator.pop(context);
        //show error to user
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
   Widget build(BuildContext context){
    return SafeArea(
      child: Scaffold(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                const SizedBox(height: 40),
                    
                // create a account
                const Text('Let\'s create an account for you..',
                  style: TextStyle(
                    color: Color.fromARGB(255, 255, 255, 255),
                    fontSize: 16,
                    ),
                ),
                    
                const SizedBox(height: 25),
                    
                //Name
                text_field(
                  controller: UsernameController,
                  hintText: 'Initial with Name',
                  obscureText: false,
                  filled: true,
                ),
                const SizedBox(height: 10),
                    
                //Registration number
                 text_field(
                  controller: regNumberControllar,
                  hintText: 'Registration Number',
                  obscureText: false,
                  filled: true,
                ),
                 
                const SizedBox(height: 10),
                //email
                 text_field(
                  controller: emailControllar,
                  hintText: 'Email Address',
                  obscureText: false,
                  filled: true,
                ),
                 
                 const SizedBox(height: 10),
                    
                //Password textfeild
                text_field(
                  controller: passwordController,
                  hintText: 'New Password',
                  obscureText: true,
                  filled:true,
                ),
                    
                const SizedBox(height: 10),
                    
                text_field(
                  controller: conPasswordController,
                  hintText: 'Confirm Password',
                  obscureText: true,
                  filled: true,
                ),
                    
                const SizedBox(height: 25),
                        
              // signin button
                signup_button(
                  onTap: signUserUp,
                  ),
                    
                  const SizedBox(height: 45),
                     
                //or continue with
               Row(
                children: [
                  Expanded(
                     child:Divider(
                      thickness: 0.5,
                      color: Colors.grey[400],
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
                      
              // signin..
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: Color.fromARGB(255, 247, 243, 243)),
                  ),
                  
                  const SizedBox(width: 4),
                  GestureDetector(
                    onTap:widget.onTap,             
                    child: const Text(
                    'Sign In',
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
        ),
      ),
    ); 
   }
}