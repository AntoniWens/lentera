import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/user.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/screen/login_screen.dart';
import 'package:lentera/screen/seperate/custom_button.dart';
import 'package:lentera/screen/seperate/custom_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();

  late ApiService apiService;

  bool obscureText = true;

  @override
  void initState() {
    apiService = ApiService();
    super.initState();
  }

  Future<void> _register(BuildContext context) async {
    ColorFontUtil.showLoading(context);

    final user  = User(name: _nameController.text, email: _emailController.text, role: '1', phone: _phoneController.text, pin: _pinController.text, address: _addressController.text, image: '', rwId: '');

    final response = await apiService.register(user);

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
        _showSnackBar('Pendaftaran Berhasil');
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen()), (e) => false);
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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 60),

                // Title
                 Text(
                  'Daftar',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: ColorFontUtil.poppins
                  ),
                ),
                Text(
                  'Silahkan daftar data anda untuk melanjutkan',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.black45,
                      fontFamily: ColorFontUtil.poppins
                  ),
                ),
                const SizedBox(height: 40),
                CustomTextField(
                  controller: _nameController,
                  hintText: 'Nama',
                  textInputType: TextInputType.text, isPassword: false,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _phoneController,
                  hintText: 'Nomor HP',
                  textInputType: TextInputType.phone, isPassword: false,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _emailController,
                  hintText: 'Email',
                  textInputType: TextInputType.emailAddress, isPassword: false,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _addressController,
                  hintText: 'Alamat',
                  textInputType: TextInputType.emailAddress, isPassword: false,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _pinController,
                  hintText: 'Masukan PIN 6 Angka',
                  isPassword: true,
                  obscureText: obscureText,
                  textInputType: TextInputType.number,
                  obscureTap: () {
                    setState(() {
                      obscureText = !obscureText;
                    });
                  },
                ),
                const SizedBox(height: 32),
                CustomButton(onTap: _handleRegister, text: 'Daftar'),
                const SizedBox(height: 24),
                RichText(text: TextSpan(
                    text: 'Sudah punya akun? ',
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontFamily: ColorFontUtil.poppins
                    ),
                    children: [
                      TextSpan(
                        text: 'Masuk',
                        recognizer: TapGestureRecognizer()..onTap = _navigateToLogin,
                        style: TextStyle(
                            fontSize: 14,
                            color: ColorFontUtil.blue,
                            fontWeight: FontWeight.bold,
                            fontFamily: ColorFontUtil.poppins
                        ),
                      )
                    ]
                )),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleRegister() {
    String name = _nameController.text.trim();
    String phone = _phoneController.text.trim();
    String email = _emailController.text.trim();
    String pin = _pinController.text.trim();

    // Validation
    if (name.isEmpty) {
      _showSnackBar('Mohon masukkan nama lengkap');
      return;
    }

    if (phone.isEmpty) {
      _showSnackBar('Mohon masukkan nomor HP');
      return;
    }

    if (!_isValidPhone(phone)) {
      _showSnackBar('Format nomor HP tidak valid');
      return;
    }

    if (email.isEmpty) {
      _showSnackBar('Mohon masukkan email');
      return;
    }

    if (!_isValidEmail(email)) {
      _showSnackBar('Format email tidak valid');
      return;
    }

    if (pin.isEmpty) {
      _showSnackBar('Mohon masukkan PIN');
      return;
    }

    if (pin.length < 4) {
      _showSnackBar('PIN minimal 4 digit');
      return;
    }

    _register(context);
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    return RegExp(r'^(\+62|62|0)8[1-9][0-9]{6,10}$').hasMatch(phone);
  }

  void _navigateToLogin() {
    Navigator.pop(context);
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.black87,
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _pinController.dispose();
    super.dispose();
  }
}