import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/preferences.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/api/response/login_response.dart';
import 'package:lentera/configuration.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:lentera/screen/change_pin_screen.dart';
import 'package:lentera/screen/main_screen.dart';
import 'package:lentera/screen/seperate/item_not_logged.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileNavScreen extends StatefulWidget {
  const ProfileNavScreen({super.key});

  @override
  State<ProfileNavScreen> createState() => _ProfileNavScreenState();
}

class _ProfileNavScreenState extends State<ProfileNavScreen> {

  String image = '';

  void setImage() {
    setState(() {
      image = Preferences.getUser()?.image ?? '';
    });
    print('${Configuration.profileUrl}$image');
  }

  late ApiService apiService;

  @override
  void initState() {
    apiService = ApiService();
    setImage();
    WidgetsBinding.instance.addPostFrameCallback((e) {
      checkUser(context);
    });
    super.initState();
  }
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> checkUser(BuildContext context) async {
    final response = await apiService.checkUser(context);
    if (response.runtimeType == LoginResponse) {
      final resp = response as LoginResponse;
      if (!resp.error) {
        await Preferences.saveUser(resp.result!.user);
        if (context.mounted) {
          Provider.of<HomeProvider>(context, listen: false).setRole();
        }
      }
    }
  }Future<void> logout(BuildContext context) async {
    final response = await apiService.logout();
    if (response is DefaultResponse) {
      if (!response.error) {
        Preferences.clear();
        await Preferences.init();
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => MainScreen()), (route) => false);
      } else {
        _showSnackBar(response.message);
      }
    } else {
      _showSnackBar('Error');
    }
  }

  Future<void> _changeImage(
      BuildContext context,
      File file
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.changeImage(file);

    if (!context.mounted) return;
    Navigator.pop(context);

    if (response.runtimeType == LoginResponse) {
      final responseData = response as LoginResponse;
      if (responseData.error) {
        if (context.mounted) {
          _showSnackBar(responseData.message);
        }
      } else {
        if (!context.mounted) return;
        await Preferences.saveUser(responseData.result!.user);
        _showSnackBar('Foto Berhasil diubah');
        setImage();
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Preferences.token().isEmpty ? Center(child: ItemNotLogged(),): Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(

                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: ColorFontUtil.red,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            final image = ImagePicker();
                            final xfile = await image.pickImage(source: ImageSource.gallery);
                            if (xfile != null) {
                              if (context.mounted) {
                                _changeImage(context,File(xfile.path) );
                              } else {
                                print('unmounted');
                              }
                            }
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: CachedNetworkImage(imageUrl: '${Configuration.profileUrl}$image',
                              placeholder: (_, __) => Image.asset('assets/images/placeholder.jpg', fit: BoxFit.fill,),
                              errorWidget: (_, __, ___) => Image.asset('assets/images/placeholder.jpg', fit: BoxFit.fill,),
                              fit: BoxFit.fill,
                              width: 50,
                              height: 50,
                            ),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Nama :', style: TextStyle(
                                fontSize: 10,
                                fontFamily: ColorFontUtil.poppins,
                                color: Colors.white,
                                fontWeight: FontWeight.w500
                            ),),
                            Text(Preferences.getUser()?.name ?? '', style: TextStyle(
                              fontSize: 13,
                              color: Colors.white,
                              fontFamily: ColorFontUtil.poppins,
                            ),),
                            Text('Nomor anda :', style: TextStyle(
                                fontSize: 10,
                                fontFamily: ColorFontUtil.poppins,
                                color: Colors.white,
                                fontWeight: FontWeight.w500
                            ),),
                            Text(Preferences.getUser()?.phone ?? '', style: TextStyle(
                              fontSize: 13,
                              color: Colors.white,
                              fontFamily: ColorFontUtil.poppins,
                            ),),

                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32,),
                  Text('Alamat anda :', style: TextStyle(
                      fontSize: 14,
                      fontFamily: ColorFontUtil.poppins,
                      color: Colors.black54,
                      fontWeight: FontWeight.w700
                  ),),
                  Text(Preferences.getUser()?.address ?? '', style: TextStyle(
                      fontSize: 12,
                      fontFamily: ColorFontUtil.poppins,
                      color: Colors.black,
                      fontWeight: FontWeight.w500
                  ),),
                  SizedBox(height: 16,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Email anda:', style: TextStyle(
                              fontSize: 14,
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.black54,
                              fontWeight: FontWeight.w700
                          ),),
                          Text(Preferences.getUser()?.email ?? '', style: TextStyle(
                              fontSize: 12,
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.black,
                              fontWeight: FontWeight.w500
                          ),),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 16,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('PIN anda:', style: TextStyle(
                              fontSize: 14,
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.black54,
                              fontWeight: FontWeight.w700
                          ),),
                          Text('******', style: TextStyle(
                              fontSize: 12,
                              fontFamily: ColorFontUtil.poppins,
                              color: Colors.black,
                              fontWeight: FontWeight.w500
                          ),),
                        ],
                      ),
                      TextButton(onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePinScreen()));
                      }, child: Text('Ubah Pin', style: TextStyle(
                          fontFamily: ColorFontUtil.poppins,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: ColorFontUtil.red
                      ),)),
                    ],
                  ),
                  GestureDetector(
                    onTap: () async {
                      final url = Uri.parse("https://wa.me/+62895374311114?text=${Uri.encodeComponent('Halo')}");

                      if (await canLaunchUrl(url)) {
                      await launchUrl(url, mode: LaunchMode.externalApplication);
                      } else {
                      throw 'Could not launch $url';
                      }
                    },
                    child: Text('Bantuan', style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: ColorFontUtil.red
                    ),),
                  )
                ],
              ),
            ),
            Center(
              child: TextButton(onPressed: () async {
                await logout(context);
              }, child: Text('Keluar', style: TextStyle(
                  fontFamily: ColorFontUtil.poppins,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: ColorFontUtil.red
              ),)),
            )
          ],
        ),
      ),
    );
  }
}
