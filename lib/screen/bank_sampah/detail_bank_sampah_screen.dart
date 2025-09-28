import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/response/sch_response.dart';
import 'package:lentera/screen/seperate/delivery_btn.dart';
import 'package:lentera/util.dart';

class DetailBankSampahScreen extends StatefulWidget {
  const DetailBankSampahScreen({super.key, required this.mode, required this.schedules});

  final String mode;
  final List<Sch> schedules;

  @override
  State<DetailBankSampahScreen> createState() => _BankSampahScreenState();
}

class _BankSampahScreenState extends State<DetailBankSampahScreen> {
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
                    child: Text('Terima Kasih telah membantu merawat kelestarian lingkungan. Petugas kami akan menjemput sampah anda pada saat jadwal penjemputan terdekat',textAlign: TextAlign.center, style: TextStyle(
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
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: widget.schedules.length,
                      itemBuilder: (context, index) {
                    return Text('${Util.hari(widget.schedules[index].dayOfWeek)} : ${widget.schedules[index].time}',textAlign: TextAlign.center, style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16
                    ),);
                  })
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Text(widget.mode == '0' ? 'Hati-Hati di jalan! Jika ingin konfirmasi jadwal lebih lanjut bisa menghubungi nomor berikut:' :'Pastikan anda berada dirumah saat jadwal tersebut! Jika ingin konfirmasi jadwal lebih lanjut bisa menghubungi nomor berikut:',textAlign: TextAlign.center, style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontWeight: FontWeight.w500
                    ),),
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
