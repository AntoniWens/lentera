import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.controller, required this.hintText, this.textInputType, this.onChanged,  this.obscureText, required this.isPassword, this.obscureTap});

  final TextEditingController controller;
  final String hintText;
  final TextInputType? textInputType;
  final Function(String s)? onChanged;
  final bool? obscureText;
  final bool isPassword;
  final VoidCallback? obscureTap;

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: Colors.white,
      controller: controller,
      obscureText: obscureText ?? false,
      keyboardType: textInputType ?? TextInputType.text,
      onChanged: onChanged,
      style:  TextStyle(color: Colors.white,fontSize: 14, fontFamily: ColorFontUtil.poppins),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle:  TextStyle(color: Colors.white70, fontSize: 14, fontFamily: ColorFontUtil.poppins),
        filled: true,
        fillColor:  ColorFontUtil.blue,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        suffixIcon: isPassword ? IconButton(onPressed: obscureTap, icon: Icon((obscureText ?? false ) ? Icons.visibility_off : Icons.visibility)) : null

      ),
    );
  }
}
