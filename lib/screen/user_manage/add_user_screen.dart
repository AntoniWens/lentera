import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/permission.dart';
import 'package:lentera/api/model/product.dart';
import 'package:lentera/api/response/bank_menus_response.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/screen/seperate/custom_button.dart';

class AddUserScreen extends StatefulWidget {
  const AddUserScreen({super.key});

  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  late ApiService apiService;

  final TextEditingController _emailC = TextEditingController();
  final TextEditingController _nameC = TextEditingController();
  final TextEditingController _phoneC = TextEditingController();

  List<Permission> permission = [
    Permission('Bank Sampah', 11),
    Permission('Bank Jelantah', 12),
    Permission('Bank Air', 13),
  ];

  List<BankMenu> bankMenus = [];

  int? _selectedPermission;
  int? _selectedBankMenu;

  Future<void> _bankMenus(
      BuildContext context,
      ) async {

    final response = await apiService.bankMenus();

    if (response is BankMenusResponse) {
      if (!response.error) {
       setState(() {
         bankMenus = response.results;
       });
      }
    }
  }

  Future<void> _addUser(
      BuildContext context,
      ) async {
    ColorFontUtil.showLoading(context);

    if (_nameC.text.isEmpty || _emailC.text.isEmpty || _phoneC.text.isEmpty || _selectedPermission == null || (_selectedPermission == 11 && _selectedBankMenu == null)) {
      _showSnackBar('Data belum lengkap');
      return;
    }

    final response = await apiService.addAdmin(_nameC.text,_emailC.text, _phoneC.text, _selectedPermission.toString(), _selectedBankMenu.toString());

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
    WidgetsBinding.instance.addPostFrameCallback((e) {
      _bankMenus(context);
    });
    super.initState();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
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
                  'Tambah User',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: TextField(
                        controller: _nameC,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          hintText: 'Nama',
                          hintStyle: TextStyle(
                            fontSize: 14,
                            fontFamily: ColorFontUtil.poppins,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: TextField(
                        controller: _emailC,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          hintText: 'Email',
                          hintStyle: TextStyle(
                            fontSize: 14,
                            fontFamily: ColorFontUtil.poppins,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: TextField(
                        controller: _phoneC,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          hintText: 'Nomor HP',
                          hintStyle: TextStyle(
                            fontSize: 14,
                            fontFamily: ColorFontUtil.poppins,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: DropdownButtonFormField<int>(
                        value: _selectedPermission,
                        dropdownColor: Colors.white,
                        hint: Text('Pilih Izin', style: TextStyle(
                            fontSize: 14,
                            fontFamily: ColorFontUtil.poppins,
                            fontWeight: FontWeight.w400
                        ),),
                        items: permission.map((e) {
                          return DropdownMenuItem<int>(
                            value: e.permission,
                            child: Text(e.name, style: TextStyle(
                              fontFamily: ColorFontUtil.poppins
                            ),),
                          );
                        }).toList(),
                        onChanged: (e) {
                          setState(() {
                            _selectedPermission = e;
                          });
                        },
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),

                        ),
                      ),
                    ),
                    _selectedPermission == 11 ?
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: DropdownButtonFormField<int>(
                        value: _selectedBankMenu,
                        dropdownColor: Colors.white,
                        hint: Text('Pilih RW', style: TextStyle(
                            fontSize: 14,
                            fontFamily: ColorFontUtil.poppins,
                            fontWeight: FontWeight.w400
                        ),),
                        items: bankMenus.map((e) {
                          return DropdownMenuItem<int>(
                            value: e.id,
                            child: Text(e.name, style: TextStyle(
                                fontFamily: ColorFontUtil.poppins
                            ),),
                          );
                        }).toList(),
                        onChanged: (e) {
                          setState(() {
                            _selectedBankMenu = e;
                          });
                        },
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.black12),
                          ),

                        ),
                      ),
                    ) : SizedBox(),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: CustomButton(onTap: () => _addUser(context), text: 'Simpan'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
