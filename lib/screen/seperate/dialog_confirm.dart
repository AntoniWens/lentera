import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';

class DialogConfirm extends StatelessWidget {
  const DialogConfirm({super.key, required this.submit});

  final VoidCallback submit;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Lanjutkan?', style: TextStyle(
                fontFamily: ColorFontUtil.poppins,
                fontSize: 14
            ),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(onPressed: () {
                  Navigator.pop(context);
                }, child: Text('Tidak', style: TextStyle(
                    fontFamily: ColorFontUtil.poppins,
                    color: ColorFontUtil.red,
                    fontSize: 14
                ),),),
                TextButton(onPressed: submit, child: Text('Ya', style: TextStyle(
                    fontFamily: ColorFontUtil.poppins,
                    color: ColorFontUtil.red,
                    fontSize: 14
                ),),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
