import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';

class DeliveryBtn extends StatelessWidget {
  const DeliveryBtn({super.key, required this.image, required this.title, required this.onTap});

  final String image;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Container(
          width: 170,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha(50),
                spreadRadius: 0.1,
                blurRadius: 0.1,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            children: [
              Image.asset(image, width: 120,height: 120,),
              Text(title,textAlign: TextAlign.center, style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: ColorFontUtil.poppins,
                  color: Colors.black
              ),)
            ],
          ),
        ),
      ),
    );
  }
}
