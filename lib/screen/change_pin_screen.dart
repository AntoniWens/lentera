import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/screen/seperate/custom_button.dart';

class ChangePinScreen extends StatefulWidget {
  const ChangePinScreen({super.key});

  @override
  State<ChangePinScreen> createState() => _ChangePinScreenState();
}

class _ChangePinScreenState extends State<ChangePinScreen> {

  late ApiService apiService;

  final _pinC = TextEditingController();
  final _confirmPinC = TextEditingController();
  final _currentPinC = TextEditingController();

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

  Future<void> _changePin(
      BuildContext context,
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.changePin(_currentPinC.text, _pinC.text);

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
        _showSnackBar('PIN berhasil diubah');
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
                'Ubah PIN',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: ColorFontUtil.poppins,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _currentPinC,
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
                hintText: 'Masukan PIN Lama',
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
              controller: _pinC,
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
                hintText: 'Masukkan PIN Baru',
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
              controller: _confirmPinC,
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
                hintText: 'Konfirmasi PIN Baru',
                hintStyle: TextStyle(
                  fontSize: 14,
                  fontFamily: ColorFontUtil.poppins,
                ),
              ),

            ),
          ),
          Spacer(),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: CustomButton(onTap: _changeM, text: 'Simpan'),
          )
        ],
      )),
    );
  }

  void _changeM() {
    if (_pinC.text.isEmpty || _confirmPinC.text.isEmpty || _currentPinC.text.isEmpty) {
      _showSnackBar('Data belum lengkap');
      return;
    }
    if (_pinC.text != _confirmPinC.text) {
      _showSnackBar('PIN tidak sama');
      return;
    }
    _changePin(context);
  }
}


