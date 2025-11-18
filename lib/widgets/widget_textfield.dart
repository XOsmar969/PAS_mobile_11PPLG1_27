import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController textEditingController;
  final String labelText;
  final bool isObscure;

  const MyTextField({
    super.key,
    required this.textEditingController,
    required this.labelText,
    this.isObscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isObscure,
      controller: textEditingController, 
      decoration: InputDecoration(
        labelText: labelText, 
        border: OutlineInputBorder(),
      ),
    );
  }
}
