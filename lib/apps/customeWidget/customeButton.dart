import 'package:flutter/material.dart';

class Customebutton extends StatelessWidget {
  final Color boxcolor;
  final Color? textcolor;
  final String text;
  final VoidCallback onTap;
  const Customebutton({
    super.key,
    required this.boxcolor,
     this.textcolor,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        width: 362,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: boxcolor,
        ),
        child: Center(child: Text(text),),
      ),
    );
  }
}
