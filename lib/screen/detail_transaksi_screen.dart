import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/api/response/orders_response.dart';
import 'package:lentera/configuration.dart';
import 'package:lentera/screen/seperate/custom_button.dart';
import 'package:lentera/screen/seperate/dialog_confirm.dart';
import 'package:lentera/util.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailTransaksiScreen extends StatefulWidget {
  const DetailTransaksiScreen({super.key, required this.data});

  final OrderData data;

  @override
  State<DetailTransaksiScreen> createState() => _DetailTransaksiScreenState();
}

class _DetailTransaksiScreenState extends State<DetailTransaksiScreen> {

  late ApiService apiService;

  final TextEditingController _countC = TextEditingController();
  final TextEditingController _priceC = TextEditingController();

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _updateOrder(
      BuildContext context,
      int id
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.updateOrder(id, 1, _countC.text,_priceC.text);

    if (!context.mounted) return;
    Navigator.pop(context);

    if (response.runtimeType == DefaultResponse) {
      final responseData = response as DefaultResponse;
      if (responseData.error) {
        if (context.mounted) {
          _showSnackBar(responseData.message);
        }
      } else {
        if (!context.mounted) return;
        Navigator.pop(context, 's');
      }
    } else {
      if (!context.mounted) return;
      _showSnackBar(response.toString());
    }
  }

  @override
  void initState() {
    apiService = ApiService();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: Column(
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
                'Detail Riwayat',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: ColorFontUtil.poppins,
                ),
              ),
            ],
          ),
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ColorFontUtil.green,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                widget.data.typeBank == 1 ? 'Bank Sampah' : widget.data.typeBank == 2 ? 'Bank Jelantah' : widget.data.typeBank == 3 ? 'Bank Air' : widget.data.typeBank == 4 ? 'Bank Sampah Eco Enzyme' : 'Laporan Sampah',
                style: TextStyle(
                  fontFamily: ColorFontUtil.poppins,
                  color: Colors.black,
                  fontSize: 22,
                ),
              ),
            ),
          ),
          widget.data.typeBank != 5 ?
          Column(
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 1,
                      blurRadius: 1,
                      offset: Offset(0, 1), // changes position of shadow
                    ),
                  ]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tipe Order', style: TextStyle(
                      fontFamily: ColorFontUtil.poppins,
                      fontSize: 12,
                      color: Colors.black26,
                      fontWeight: FontWeight.w500
                    ),),
                    Text(widget.data.typeOrder == 0 ? 'Pengantaran' :'Penjemputan', style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontSize: 14,
                        fontWeight: FontWeight.w500
                    ),),
                    SizedBox(height: 8,),
                    widget.data.typeBank == 3 ? Row(
                      children: [
                        Image.asset('assets/images/drop.png', width: 12,height: 12,),
                        SizedBox(width: 4,),
                        Text('${widget.data.count}L', style: TextStyle(
                            fontFamily: ColorFontUtil.poppins,
                            fontSize: 12,
                            color: ColorFontUtil.blue
                        ),),
                        SizedBox(width: 8,),
                        Text(Util.toRupiah(widget.data.price), style: TextStyle(
                            fontFamily: ColorFontUtil.poppins,
                            fontSize: 12,
                            color: ColorFontUtil.blue
                        ),),
                      ],
                    ) : SizedBox(),
                    SizedBox(height: 8,),
                    Text('Tanggal', style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontSize: 12,
                        color: Colors.black26,
                        fontWeight: FontWeight.w500
                    ),),
                    Text(widget.data.createdAt, style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontSize: 14,
                        fontWeight: FontWeight.w500
                    ),),
                    SizedBox(height: 8,),
                    Text('Status saat ini', style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontSize: 12,
                        color: Colors.black26,
                        fontWeight: FontWeight.w500
                    ),),
                    Text(widget.data.status == 1 ? 'Selesai' : 'Pending', style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontSize: 14,
                        color: widget.data.status == 1 ? ColorFontUtil.green : ColorFontUtil.red,
                        fontWeight: FontWeight.w500
                    ),),
                  ],
                )
              ),
              widget.data.status == 1 && widget.data.typeBank != 3 ? Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(16),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 1,
                          offset: Offset(0, 1), // changes position of shadow
                        ),
                      ]
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jumlah', style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 12,
                          color: Colors.black26,
                          fontWeight: FontWeight.w500
                      ),),
                      Text(widget.data.count.toString(), style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 14,
                          fontWeight: FontWeight.w500
                      ),),
                      SizedBox(height: 8,),
                      Text('Harga', style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 12,
                          color: Colors.black26,
                          fontWeight: FontWeight.w500
                      ),),
                      Text(Util.toRupiah(widget.data.price), style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontSize: 14,
                          fontWeight: FontWeight.w500
                      ),),
                    ],
                  )
              ) : SizedBox(),
              widget.data.status == 0 && widget.data.typeBank != 3 ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: _countC,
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
                    hintText: 'Jumlah',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      fontFamily: ColorFontUtil.poppins,
                    ),

                  ),
                ),
              ) : SizedBox.shrink(),
              widget.data.status == 0 && widget.data.typeBank != 3 ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  controller: _priceC,
                  keyboardType: TextInputType.number,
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
              ) : SizedBox.shrink(),
            ],
          ) : Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl:
                    '${Configuration.laporUrl}${widget.data.lapor!.image}',
                    placeholder:
                        (_, __) => Image.asset(
                      'assets/images/placeholder.jpg',
                      fit: BoxFit.fill,
                    ),
                    errorWidget: (_,__,___) => Image.asset(
                      'assets/images/placeholder.jpg',
                      fit: BoxFit.fill,
                    ),
                    fit: BoxFit.fill,
                    width: double.infinity,
                    height: 150,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.data.lapor?.address ?? '',
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: ColorFontUtil.poppins,
                              fontWeight: FontWeight.w400,
                              color: Colors.black45,
                            ),
                          ),
                        ),
                        IconButton(onPressed: () {
                          openMapWithCoords(widget.data.lapor!.latitude, widget.data.lapor!.longitude);
                        }, icon: Icon(Icons.map_sharp))
                      ],
                    ),
                    Text(
                      'Note : ${widget.data.lapor?.note ?? ''}',
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: ColorFontUtil.poppins,
                        fontWeight: FontWeight.w400,
                        color: Colors.black45,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          Spacer(),
          widget.data.status == 0 ? Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            child: CustomButton(onTap: () {
              showDialog(context: context, builder: (contextM) {
                return DialogConfirm(
                  submit: () {
                    Navigator.pop(context);
                    if (widget.data.typeBank == 3) {
                      _updateOrder(context, widget.data.id);
                      return;
                    }
                    if (_countC.text.isEmpty || _priceC.text.isEmpty) {
                      _showSnackBar('Isi Jumlah dan Harga');
                    } else {
                      _updateOrder(context, widget.data.id);
                    }
                  },
                );
              });
            }, text: 'Selesai'),
          ) : SizedBox()
        ],
      )),
    );
  }

  Future<void> openMapWithCoords(String lat, String lng) async {
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak bisa membuka Google Maps.';
    }
  }
}
