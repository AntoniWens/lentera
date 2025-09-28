import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ColorFontUtil {
  static String poppins = 'Poppins';
  static String limeLight = 'Limelight';
  static Color blue  = Color(0xFF1976D2);
  static Color red  = Color(0xFFD32F2F);
  static Color green  = Color(0xFF7FA713);

  static void showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return  Dialog(
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Lottie.asset('assets/lottie/loading.json', width: 70, height: 70),
                Text('Please wait...', style: TextStyle(
                  fontFamily: ColorFontUtil.poppins,
                  fontSize: 12,
                  color: Colors.black45,
                  fontWeight: FontWeight.w400,
                ),)
              ],
            ),
          ),
        );
      },
    );
  }
}