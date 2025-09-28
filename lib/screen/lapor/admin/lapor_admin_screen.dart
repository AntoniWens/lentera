import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';

class LaporAdminScreen extends StatefulWidget {
  const LaporAdminScreen({super.key});

  @override
  State<LaporAdminScreen> createState() => _RwScreenState();
}

class _RwScreenState extends State<LaporAdminScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Image.asset(
                    'assets/images/back-button.png',
                    width: 24,
                    height: 24,
                  ),
                ),
                Text(
                  'Laporan Sampah',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(itemCount: 1,
              itemBuilder: (context, index) {
                return Container();
              }),
            )
          ],
        ),
      ),
    );
  }
}
