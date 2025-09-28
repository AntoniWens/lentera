import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/response/data_report_response.dart';
import 'package:lentera/util.dart';

class ItemSampah extends StatelessWidget {
  const ItemSampah({super.key, required this.data});

  final DataReportItem data;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(50),
            spreadRadius: 0.2,
            blurRadius: 0.5,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(width: 8,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.phone, style: TextStyle(
                  fontFamily: ColorFontUtil.poppins,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),),
                Text('Jumlah : ${data.count} KG', style: TextStyle(
                  fontFamily: ColorFontUtil.poppins,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),),
                SizedBox(height: 0,),
                Text('Harga : ${Util.toRupiah(data.price)}', style: TextStyle(
                  fontFamily: ColorFontUtil.poppins,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),),
                SizedBox(height: 8,),
                Text(data.createdAt, style: TextStyle(
                  fontFamily: ColorFontUtil.poppins,
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: Colors.black38,
                ),),
              ],
            ),
          )
        ],
      ),
    );
  }
}
