import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/preferences.dart';
import 'package:lentera/api/response/login_response.dart';
import 'package:lentera/screen/forgot_password_screen.dart';
import 'package:lentera/screen/main_screen.dart';
import 'package:lentera/screen/register_screen.dart';
import 'package:lentera/screen/seperate/custom_button.dart';
import 'package:lentera/screen/seperate/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginScreen> {
  final TextEditingController _phoneEmailController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();

  late ApiService apiService;

  bool obscureText = true;

  @override
  void initState() {
    apiService = ApiService();
    super.initState();
  }

  Future<void> _login(BuildContext context) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.login(_phoneEmailController.text, _pinController.text);

    if (!context.mounted) return;
    Navigator.pop(context);

    if (response.runtimeType == LoginResponse) {
      final responseData = response as LoginResponse;
      if (responseData.error) {
        if (context.mounted) {
          _showSnackBar(responseData.message);
        }
      } else {
        await Preferences.saveSession(responseData.result!.token, responseData.result!.user);
        if (!context.mounted) return;
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => MainScreen()), (e) => false);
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
            // Main content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Title
                    Text(
                      'Silahkan Masuk',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: ColorFontUtil.poppins
                      ),
                    ),
                    const SizedBox(height: 40),
                    CustomTextField(
                      controller: _phoneEmailController,
                      hintText: 'Nomor HP/Email',
                      textInputType: TextInputType.emailAddress, isPassword: false,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _pinController,
                      hintText: 'PIN',
                      obscureText: obscureText,
                      textInputType: TextInputType.number, isPassword: true,
                      obscureTap: () {
                        setState(() {
                          obscureText = !obscureText;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    CustomButton(onTap: _handleLogin, text: 'Masuk'),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPasswordScreen()));
                      },
                      child:  Text(
                        'Lupa PIN',
                        style: TextStyle(
                          fontSize: 14,
                          color: ColorFontUtil.blue,
                          fontFamily: ColorFontUtil.poppins
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(text: TextSpan(
                        text: 'Belum punya akun? ',
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                            fontFamily: ColorFontUtil.poppins
                        ),
                        children: [
                          TextSpan(
                            text: 'Daftar',
                            recognizer: TapGestureRecognizer()..onTap = _navigateToRegister,
                            style: TextStyle(
                                fontSize: 14,
                                color: ColorFontUtil.blue,
                                fontWeight: FontWeight.bold,
                                fontFamily: ColorFontUtil.poppins
                            ),
                          )
                        ]
                    )),
                  ],
                ),
              ),
            ),

            // Bottom Navigation
          ],
        ),
      ),
    );
  }

  void _handleLogin() {
    String phoneEmail = _phoneEmailController.text.trim();
    String pin = _pinController.text.trim();

    if (phoneEmail.isEmpty) {
      _showSnackBar('Mohon masukkan nomor HP atau email');
      return;
    }

    if (pin.isEmpty) {
      _showSnackBar('Mohon masukkan PIN');
      return;
    }

    _login(context);
  }
  void _navigateToRegister() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage()));
  }

  void _handleForgotPin() {
    // TODO: Navigate to forgot PIN page
    _showSnackBar('Navigasi ke halaman lupa PIN');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _phoneEmailController.dispose();
    _pinController.dispose();
    super.dispose();
  }
}