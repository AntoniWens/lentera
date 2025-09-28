import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/product.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/screen/seperate/custom_button.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {

  late ApiService apiService;

  final TextEditingController _nameC = TextEditingController();
  final TextEditingController _priceC = TextEditingController();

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

  Future<void> _addProduct(
      BuildContext context,
      ) async {
    ColorFontUtil.showLoading(context);

    final product = Product(name: _nameC.text, price: int.parse(_priceC.text), id: 0, image: '');

    final response = await apiService.addProduct(selectedFile!,product);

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
                'Tambah Produk',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: ColorFontUtil.poppins,
                ),
              ),
            ],
          ),
          SizedBox(height: 16,),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () async {
                      final image = ImagePicker();
                      final xfile = await image.pickImage(source: ImageSource.gallery);
                      if (xfile != null) {
                        setState(() {
                          selectedFile = File(xfile.path);
                        });
                      }
                    },
                    child: Container(
                      width: 160,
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
                      ) : Image.file(selectedFile!, fit: BoxFit.fill,),
                    ),
                  ),
                  SizedBox(height: 16,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: TextField(
                      controller: _nameC,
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
                        hintText: 'Nama Produk',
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
                      controller: _priceC,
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
                  Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),child: CustomButton(onTap: _add, text: 'Simpan'))
                ],
              ),
            ),
          )
        ],
      )),
    );
  }

  void _add() {

    if (selectedFile == null) {
      _showSnackBar('Foto harus di isi');
      return;
    }

    if (_nameC.text.isEmpty) {
      _showSnackBar('Nama harus di isi');
      return;
    }

    if (_priceC.text.isEmpty) {
      _showSnackBar('Harga harus di isi');
      return;
    }

    _addProduct(context);
  }
}
