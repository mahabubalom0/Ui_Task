import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ui_task/apps/data/allcolor.dart';

class Custometextfilled extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final Widget? icons;
  final String text;
  final String? Function(String?)? Validator;
  final bool? obscureText;
  final TextInputType? keyboardType;

  const Custometextfilled({
    super.key,
    this.controller,
    required this.hintText,
    this.icons,
    required this.text,
    this.Validator,
    this.obscureText,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: const TextStyle(color: Colors.white, fontSize: 14)),
        const SizedBox(height: 8),
        TextFormField(
          keyboardType: keyboardType ?? TextInputType.text,
          controller: controller,
          validator: Validator,
          obscureText: obscureText == false,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.grey[700]),
            filled: true,
            fillColor: const Color(0xFF111111),
            suffixIcon: icons,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF222222)),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF333333)),
            ),
          ),
        ),
      ],
    );
  }
}
