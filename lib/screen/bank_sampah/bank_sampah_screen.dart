import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/order.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/api/response/order_response.dart';
import 'package:lentera/screen/bank_sampah/detail_bank_air_screen.dart';
import 'package:lentera/screen/bank_sampah/detail_bank_sampah_screen.dart';
import 'package:lentera/screen/seperate/delivery_btn.dart';
import 'package:lentera/screen/seperate/dialog_bank_air.dart';
import 'package:lentera/screen/seperate/dialog_confirm.dart';

class BankSampahScreen extends StatefulWidget {
  const BankSampahScreen({super.key, required this.title, required this.rwId});

  final String title;
  final int rwId;

  @override
  State<BankSampahScreen> createState() => _BankSampahScreenState();
}

class _BankSampahScreenState extends State<BankSampahScreen> {
  late ApiService apiService;

  bool checked = false;
  bool checked1 = false;

  @override
  void initState() {
    apiService = ApiService();

    if (widget.title == 'Bank Sampah') {
      setState(() {
        checked = false;
        checked1 = true;
      });
    }

    super.initState();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _order(
    BuildContext context,
    int typeOrder,
    int count,
    int price,
  ) async {
    ColorFontUtil.showLoading(context);

    final order = Order(
      typeBank: (checked && checked1) ? 6 : (checked) ? 4 :
          widget.title == 'Bank Sampah'
              ? 1
              : widget.title == 'Bank Jelantah'
              ? 2
              : 3,
      typeOrder: typeOrder,
      count: count,
      price: price,
      rwId: widget.rwId
    );

    final response = await apiService.order(order);

    if (!context.mounted) return;
    Navigator.pop(context);

    if (response is OrderResponse) {
      if (response.error) {
        if (context.mounted) {
          _showSnackBar(response.message);
        }
      } else {
        if (!context.mounted) return;
        if (widget.title == 'Bank Air') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder:
                  (context) => DetailBankAirScreen(mode: typeOrder.toString()),
            ),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder:
                  (context) =>
                      DetailBankSampahScreen(mode: typeOrder.toString(), schedules: response.results.schedules,),
            ),
          );
        }
      }
    } else {
      if (!context.mounted) return;
      _showSnackBar(response.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.all(16),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ColorFontUtil.green,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            widget.title,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.limeLight,
                              color: Colors.black,
                              fontSize: 22,
                            ),
                          ),
                          widget.title == 'Bank Air'
                              ? SizedBox()
                              : Text(
                            'Saldo anda',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                          widget.title == 'Bank Air'
                              ? SizedBox()
                              : Text(
                            '100.000',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    widget.title == 'Bank Sampah'
                        ? Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 32, vertical: 0),
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: ColorFontUtil.green,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Selamat!',
                            style: TextStyle(
                              fontFamily: ColorFontUtil.limeLight,
                              color: Colors.black,
                              fontSize: 22,
                            ),
                          ),
                          Text(
                            'Anda telah menjaga bumi dari',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'XXX KG Sampah',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    )
                        : widget.title == 'Bank Air'
                        ? Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 32, vertical: 0),
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: ColorFontUtil.green,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Air daur ulang boleh boleh digunakan untuk cuci motor, menyiram tanaman dan aktivitas tidak berhubungan dengan makan/minum',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                        : Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 32, vertical: 0),
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: ColorFontUtil.green,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Selamat!',
                            style: TextStyle(
                              fontFamily: ColorFontUtil.limeLight,
                              color: Colors.black,
                              fontSize: 22,
                            ),
                          ),
                          Text(
                            'Anda telah menjaga',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'Ekosistem air dari',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'XXX Liter Limbah Minyak',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32),
                    widget.title == 'Bank Sampah'   ?Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Checkbox(value: checked,activeColor: ColorFontUtil.blue, onChanged: (e) {
                              setState(() {
                                checked = e!;
                              });
                            }),
                            Text('Nabung Eco Enzyme', style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              fontSize: 14,
                            ),)
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Checkbox(value: checked1,activeColor: ColorFontUtil.blue, onChanged: (e) {
                              setState(() {
                                if (checked || checked1 == false) {
                                  checked1 = e!;
                                }
                              });
                            }),
                            Text('Nabung Sampah', style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              fontSize: 14,
                            ),)
                          ],
                        )
                      ],
                    ): SizedBox(),
                    DeliveryBtn(
                      image: 'assets/images/delivery.jpg',
                      title:
                      widget.title == 'Bank Air'
                          ? 'Pesan Antar'
                          : 'Jemput Di Rumah',
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (contextM) {
                            return widget.title == 'Bank Air'
                                ? DialogBankAir(
                              submit: (count, price) {
                                Navigator.pop(context);
                                _order(context, 1, count, price);
                              },
                            )
                                : DialogConfirm(
                              submit: () {
                                Navigator.pop(context);
                                _order(context, 1, 0, 0);
                              },
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(height: 16),
                    DeliveryBtn(
                      image: 'assets/images/send.jpg',
                      title:
                      widget.title == 'Bank Air'
                          ? 'Pesan Ambil'
                          : widget.title == 'Bank Jelantah'
                          ? 'Antar Ke Bank Jelantah'
                          : 'Antar Ke Bank Sampah',
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (contextM) {
                            return widget.title == 'Bank Air'
                                ? DialogBankAir(
                              submit: (count, price) {
                                Navigator.pop(context);
                                _order(context, 0, count, price);
                              },
                            )
                                : DialogConfirm(
                              submit: () {
                                Navigator.pop(context);
                                _order(context, 0, 0, 0);
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
