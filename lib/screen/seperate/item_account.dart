import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/response/admins_response.dart';

class ItemAccount extends StatelessWidget {
  const ItemAccount({super.key, required this.data, required this.onTap, required this.onDelete});

  final Admin data;
  final VoidCallback onTap;
  final Function(int id) onDelete;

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
            Image.asset('assets/images/user.png', width: 40,height: 40,),
            SizedBox(width: 16,),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.name, style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),),
                        Text(data.phone, style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),),
                        Text(data.email, style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),),
                        SizedBox(height: 8,),
                        Text('Izin : ${data.role == 11 ? 'Bank Sampah - ${data.rw}' : data.role == 12 ? 'Bank Jelantah' : 'Bank Air'}', style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Colors.black54,
                        ),),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            IconButton(onPressed: () {
              showDialog(context: context, builder: (context) {
                return Dialog(
                  backgroundColor: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Ingin Hapus User Ini ?', style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 14,
                          color: Colors.black
                        ),),
                        SizedBox(height: 16,),
                        Row(
                          children: [
                            Expanded(
                              child: TextButton(onPressed: () {
                                Navigator.pop(context);
                              }, child: Text('Batal',style: TextStyle(
                                  fontFamily: ColorFontUtil.poppins,
                                color: ColorFontUtil.red
                              ),)),
                            ),
                            SizedBox(width: 8,),
                            Expanded(
                              child: TextButton(onPressed: () {
                                onDelete.call(data.id);
                              }, child: Text('Hapus', style: TextStyle(
                                fontFamily: ColorFontUtil.poppins,
                                color: ColorFontUtil.red
                              ),)),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              });
            }, icon: Icon(Icons.delete, color: ColorFontUtil.red,))
          ],
        ),
      ),
    );
  }
}
