import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/screen/login_screen.dart';

class ItemNotLogged extends StatelessWidget {
  const ItemNotLogged({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Silahkan Login Dulu', style: TextStyle(
          fontFamily: ColorFontUtil.poppins,
          fontSize: 16,
        ),),
        SizedBox(height: 16,),
        ElevatedButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
        },style: ButtonStyle(
          backgroundColor:  WidgetStatePropertyAll(ColorFontUtil.red),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8)
          ))
        ), child: Text('Login', style: TextStyle(
          fontFamily: ColorFontUtil.poppins,
          fontSize: 14,
          color: Colors.white,
        ),))
      ],
    );
  }
}
