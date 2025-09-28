
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/screen/seperate/custom_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {

  final _emailC = TextEditingController();

  late ApiService apiService;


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

  Future<void> _forgot(
      BuildContext context,
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.forgotPassword(_emailC.text);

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
        _showSnackBar('Email reset berhasil dikirim, silahkan cek email anda');
        Navigator.pop(context, 'S');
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
                'Reset PIN',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: ColorFontUtil.poppins,
                ),
              ),
            ],
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/gmail.png', width: 120,height: 120,),
                SizedBox(height: 32,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    controller: _emailC,
                    keyboardType: TextInputType.emailAddress,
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
                      hintText: 'Masukan Email',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        fontFamily: ColorFontUtil.poppins,
                      ),
            
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomButton(onTap: _for, text: 'Kirim'),
                )
              ],
            ),
          )
        ],
      )),
    );
  }
  void _for() {
    if (_emailC.text.isEmpty) {
      _showSnackBar('Data belum lengkap');
      return;
    }
    _forgot(context);
  }
}
