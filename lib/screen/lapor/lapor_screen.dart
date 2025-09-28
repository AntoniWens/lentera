import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/lapor.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/screen/lapor/pick_location_screen.dart';
import 'package:lentera/screen/seperate/custom_button.dart';

class LaporScreen extends StatefulWidget {
  const LaporScreen({super.key});

  @override
  State<LaporScreen> createState() => _LaporScreenState();
}

class _LaporScreenState extends State<LaporScreen> {

  late ApiService apiService;

  double latitude = 0.0;
  double longitude = 0.0;

  final TextEditingController _noteC = TextEditingController();
  final TextEditingController _addressC = TextEditingController();

  File? selectedFile;

  @override
  void initState() {
    apiService = ApiService();
    super.initState();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _laporOrder(
      BuildContext context,
      ) async {
    ColorFontUtil.showLoading(context);

    final lapor = Lapor(latitude: latitude, longitude: longitude, note: _noteC.text, address: _addressC.text);

    final response = await apiService.orderLapor(selectedFile!,lapor,5);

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
        _showSnackBar('Laporan berhasil dibuat');
        Navigator.pop(context);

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
                  'Lapor Sampah',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  SizedBox(height: 16,),
                  GestureDetector(
                    onTap: () {

                      showModalBottomSheet(context: context, builder: (context) {
                        return Container(
                          width: double.infinity,
                          color: Colors.white,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  Navigator.pop(context);
                                  final image = ImagePicker();
                                  final xfile = await image.pickImage(source: ImageSource.camera);
                                  if (xfile != null) {

                                    setState(() {
                                      selectedFile = File(xfile.path);
                                    });
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text('Kamera', style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: ColorFontUtil.poppins,
                                    color: Colors.black
                                  ),),
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  Navigator.pop(context);
                                  final image = ImagePicker();
                                  final xfile = await image.pickImage(source: ImageSource.gallery);
                                  if (xfile != null) {
                                    setState(() {
                                      selectedFile = File(xfile.path);
                                    });
                                  }
                                  },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text('Gallery', style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: ColorFontUtil.poppins,
                                      color: Colors.black
                                  ),),
                                ),
                              )
                            ],
                          ),
                        );
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      height: 160,
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: selectedFile == null ? Center(
                        child: Image.asset(
                          'assets/images/pick_image.png',
                          width: 32,
                          height: 32,
                          fit: BoxFit.fill,
                        ),
                      ) : ClipRRect(borderRadius: BorderRadius.circular(10),child: Image.file(selectedFile!, fit: BoxFit.fill,)),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: _addressC,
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
                  hintText: 'Lokasi',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontFamily: ColorFontUtil.poppins,
                  ),

                ),
                onTap: () async {
                  final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => PickLocationScreen()));
                  if (result != null) {
                    latitude = result['latitude'];
                    longitude = result['longitude'];
                    _addressC.text = result['address'];
                  }
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: _noteC,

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
                  hintText: 'Keterangan',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),

              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: CustomButton(onTap: () {
               _add();
              }, text: 'Kirim'),
            )
          ],
        ),
      ),
    );
  }

  void _add() {

    if (selectedFile == null) {
     _showSnackBar('Foto harus di isi');
     return;
    }

    if (latitude == 0.0 && longitude == 0.0) {
      _showSnackBar('Pilih lokasi terlebih dahulu');
      return;
    }

    _laporOrder(context);
  }
}
