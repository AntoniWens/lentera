import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/screen/seperate/delivery_btn.dart';

class DetailBankAirScreen extends StatefulWidget {
  const DetailBankAirScreen({super.key, required this.mode});

  final String mode;

  @override
  State<DetailBankAirScreen> createState() => _BankSampahScreenState();
}

class _BankSampahScreenState extends State<DetailBankAirScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(onPressed: () {
                  Navigator.pop(context);
                }, icon: Image.asset('assets/images/back-button.png', width: 24,height: 24,)),
                Center(child: Image.asset(widget.mode == '0' ? 'assets/images/send.jpg' :'assets/images/delivery.jpg', width: 170,height: 170,)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Text('Terima Kasih telah berkontribusi terhadap upaya mengurangi pencemaran air sungai, air yang anda beli merupakan air daur ulang. jangan diminum atau dimasak ya',textAlign: TextAlign.center, style: TextStyle(
                      fontFamily: ColorFontUtil.poppins,
                      fontWeight: FontWeight.w500
                    ),),
                  ),
                ),
                SizedBox(height: 16,),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(16),
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: ColorFontUtil.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      widget.mode == '0' ?Text('Silahkan ambil air di bank air. Jangan lupa bawa wadah air nya ya!',textAlign: TextAlign.center, style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 16
                      ),):
                      Text('Air akan segera kami antar. Siapkan wadah airnya ya!',textAlign: TextAlign.center, style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 16
                      ),),],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
