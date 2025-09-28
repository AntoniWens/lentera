
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';

class HomeButton extends StatelessWidget {
  const HomeButton({super.key, required this.title, required this.onTap, required this.image});

  final String title;
  final String image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(50),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(0, 1),
            ),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Image.asset(image, width: 70,height: 70,),
            Text(title, textAlign: TextAlign.center, style: TextStyle(
                fontSize: 14,
                fontFamily: ColorFontUtil.poppins,
                fontWeight: FontWeight.w500,
                color: Colors.black87
            ),)
          ],
        ),
      ),
    );
  }
}
