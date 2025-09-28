import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/response/orders_response.dart';
import 'package:lentera/util.dart';

class ItemHistory extends StatelessWidget {
  const ItemHistory({super.key, required this.data, required this.onTap});

  final OrderData data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            Image.asset(data.typeBank == 1 ? 'assets/images/bg.jpg' : data.typeBank == 2 ? 'assets/images/oil.jpg' : data.typeBank == 3 ? 'assets/images/daur.png' : 'assets/images/bg.jpg', width: 40,height: 40,),
            SizedBox(width: 8,),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.typeBank == 1 ? 'Bank Sampah' : data.typeBank == 2 ? 'Bank Jelantah' : data.typeBank == 3 ? 'Bank Air' : data.typeBank == 6 ? 'Bank Sampah & Eco Enzyme' :'Eco Enzyme', style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),),
                        data.rw != null ?Text(data.rw!, style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),) :SizedBox(),
                        data.typeBank == 3 ? Row(
                          children: [
                            Image.asset('assets/images/drop.png', width: 12,height: 12,),
                            SizedBox(width: 4,),
                            Text('16L', style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              fontSize: 12,
                              color: ColorFontUtil.blue
                            ),),
                            SizedBox(width: 8,),
                            Text(Util.toRupiah(data.price), style: TextStyle(
                                fontFamily: ColorFontUtil.poppins,
                                fontSize: 12,
                                color: ColorFontUtil.blue
                            ),),
                          ],
                        ) : SizedBox(),
                        Text(data.typeOrder == 1 ?'Penjemputan' : 'Pengantaran', style: TextStyle(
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
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color:data.status == 0 ? Colors.grey : ColorFontUtil.green,
                      borderRadius: BorderRadius.circular(8),

                    ),
                    child: Text(data.status == 0 ?'Pending' : 'Selesai', style: TextStyle(
                      fontFamily: ColorFontUtil.poppins,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
