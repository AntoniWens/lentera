import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/screen/seperate/custom_button.dart';

class DialogBankAir extends StatefulWidget {
  const DialogBankAir({super.key, required this.submit});

  final Function(int count, int price) submit;

  @override
  State<DialogBankAir> createState() => _DialogBankAirState();
}

class _DialogBankAirState extends State<DialogBankAir> {
  final TextEditingController jumlahController = TextEditingController();
  final TextEditingController hargaController = TextEditingController();

  @override
  void dispose() {
    jumlahController.dispose();
    hargaController.dispose();
    super.dispose();
  }

  void _updateHarga(String value) {
    final jumlah = int.tryParse(value) ?? 0;
    final harga = jumlah * 1000;
    hargaController.text = harga.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Input Detail Untuk Bank Air', style: TextStyle(
                fontFamily: ColorFontUtil.poppins,
                fontSize: 14
            ),),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: jumlahController,
                keyboardType: TextInputType.number,
                onChanged: _updateHarga,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black12,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black12,
                    ),
                  ),
                  hintText: 'Jumlah /Liter',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: hargaController,
                keyboardType: TextInputType.number,
                readOnly: true,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black12,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: Colors.black12,
                    ),
                  ),
                  hintText: 'Harga',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ),
            ),
            CustomButton(onTap: () {
              widget.submit.call(int.parse(jumlahController.text), int.parse(hargaController.text));
            }, text: 'Kirim')
          ],
        ),
      ),
    );
  }
}
