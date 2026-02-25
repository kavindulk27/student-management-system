// ignore_for_file: prefer_typing_uninitialized_variables, camel_case_types

import 'package:flutter/material.dart';


class text_field extends StatelessWidget {
 final controller;
 final String hintText;
 final bool obscureText;
 
 
  const text_field({
    super.key,
    required this.controller,
    required this.hintText,
    required this.obscureText, required bool filled,
    });

  @override
  Widget build(BuildContext context){
    return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child:TextField(
                controller: controller,
                obscureText: obscureText,
                decoration: InputDecoration(
                  enabledBorder: const OutlineInputBorder(
                     borderSide: BorderSide(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  focusedBorder: const OutlineInputBorder(
                     borderSide: BorderSide(color: Color.fromARGB(255, 189, 189, 189)),
                  ),
                  fillColor: const Color.fromARGB(168, 238, 238, 238),
                  filled: true,
                  hintText: hintText,
                ),

              ),
            );

  }
}