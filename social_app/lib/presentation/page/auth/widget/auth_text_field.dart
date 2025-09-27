// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final bool isObscured;

  const AuthTextField({
    super.key,
    this.hintText,
    this.controller,
    this.isObscured = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
      ),
      style: const TextStyle(
        color: Color(0xFFf4f4f6),
      ),
      cursorColor: Theme.of(context).colorScheme.surface,
      obscureText: isObscured,
    );
  }
}
