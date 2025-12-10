import 'package:flutter/material.dart';
import 'package:flutter_app/Constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final hint;
  final bool obscureText;
  const CustomTextField(
      {super.key,
      required this.controller,
      required this.hint,
      this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText,
      controller: controller,
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(Constants.textFieldBorderRadius.r)),
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400])),
    );
  }
}
