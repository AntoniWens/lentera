import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/preferences.dart';
import 'package:lentera/api/response/login_response.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:lentera/screen/bank_sampah/admin/air_screen.dart';
import 'package:lentera/screen/bank_sampah/admin/bank_sampah_admin_screen.dart';
import 'package:lentera/screen/bank_sampah/admin/jelantah_screen.dart';
import 'package:lentera/screen/bank_sampah/admin/rw_screen.dart';
import 'package:lentera/screen/bank_sampah/bank_sampah_choose_screen.dart';
import 'package:lentera/screen/bank_sampah/bank_sampah_screen.dart';
import 'package:lentera/screen/lapor/admin/lapor_admin_screen.dart';
import 'package:lentera/screen/lapor/lapor_screen.dart';
import 'package:lentera/screen/produk/product_screen.dart';
import 'package:lentera/screen/seperate/home_button.dart';
import 'package:lentera/screen/seperate/item_not_logged.dart';
import 'package:lentera/screen/user_manage/user_manage_screen.dart';
import 'package:provider/provider.dart';

class HomeNavScreen extends StatefulWidget {
  const HomeNavScreen({super.key});

  @override
  State<HomeNavScreen> createState() => _HomeNavScreenState();
}

class _HomeNavScreenState extends State<HomeNavScreen> {

  late ApiService apiService;

  @override
  void initState() {
    super.initState();
    apiService = ApiService();
    WidgetsBinding.instance.addPostFrameCallback((e) {
      checkUser(context);
    });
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
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorFontUtil.blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    'CLEANERA',
                    style: TextStyle(
                      fontFamily: ColorFontUtil.limeLight,
                      color: Colors.white,
                      fontSize: 22,
                    ),
                  ),
                  Text(
                    'Cleanera by CSR IT Surabaya',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: ColorFontUtil.poppins,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  (provider.role == "11" || provider.role == '0' || provider.role == '1') ? Expanded(
                    child: HomeButton(
                      title: 'Bank Sampah',
                      onTap: () {
                        if (Preferences
                            .token()
                            .isEmpty) {
                          showDialog(context: context, builder: (context) {
                            return Dialog(
                              backgroundColor: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: ItemNotLogged(),
                              ),
                            );
                          });
                          return;
                        }
                        if (provider.role == "11") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                              RwScreen(title: 'RW ${Preferences.getUser()!.rwId}', id: int.parse(Preferences.getUser()!.rwId), bankId: "1",)
                            ),
                          );
                          return;
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                            Provider
                                .of<HomeProvider>(context, listen: false)
                                .role == '0'
                                ? BankSampahAdminScreen()
                                : BankSampahChooseScreen(),
                          ),
                        );
                      },
                      image: 'assets/images/coin_recycle.jpg',
                    ),
                  ) : SizedBox(),
                  (provider.role == '0' || provider.role == '1') ? SizedBox(width: 24) :SizedBox(),
                  (provider.role == "12" || provider.role == '0' || provider.role == '1') ? Expanded(
                    child: HomeButton(
                      title: 'Bank Jelantah',
                      onTap: () {
                        if (Preferences
                            .token()
                            .isEmpty) {
                          showDialog(context: context, builder: (context) {
                            return Dialog(
                              backgroundColor: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: ItemNotLogged(),
                              ),
                            );
                          });
                          return;
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                            Provider
                                .of<HomeProvider>(context, listen: false)
                                .role == '0' || Provider
                                .of<HomeProvider>(context, listen: false)
                                .role == '12'
                                ? JelantahScreen()
                                : BankSampahScreen(title: 'Bank Jelantah', rwId: 0,),
                          ),
                        );
                      },
                      image: 'assets/images/oil.jpg',
                    ),
                  ):SizedBox(),
                ],
              ),
            ),
            SizedBox(height: 16),
            (provider.role == '1') ?
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                HomeButton(
                  title: 'Lapor Sampah',
                  onTap: () {
                    if (Preferences
                        .token()
                        .isEmpty) {
                      showDialog(context: context, builder: (context) {
                        return Dialog(
                          backgroundColor: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: ItemNotLogged(),
                          ),
                        );
                      });
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                        Provider
                            .of<HomeProvider>(context, listen: false)
                            .role == '0'
                            ? LaporAdminScreen()
                            : LaporScreen(),
                      ),
                    );
                  },
                  image: 'assets/images/pin.jpg',
                ),
              ],
            ) : SizedBox(),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  (provider.role == '0' || provider.role == '1') ? Expanded(
                    child: HomeButton(
                      title: 'Bank Produk',
                      onTap: () {
                        if (Preferences
                            .token()
                            .isEmpty) {
                          showDialog(context: context, builder: (context) {
                            return Dialog(
                              backgroundColor: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: ItemNotLogged(),
                              ),
                            );
                          });
                          return;
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductScreen(),
                          ),
                        );
                      },
                      image: 'assets/images/daur.png',
                    ),
                  ) : SizedBox(),
                  (provider.role == '0' || provider.role == '1') ? SizedBox(width: 24) :SizedBox(width: 24,),
                  (provider.role == '0' || provider.role == '13' || provider.role == '1') ?
                  Expanded(
                    child: HomeButton(
                      title: 'Bank Air',
                      onTap: () {
                        if (Preferences
                            .token()
                            .isEmpty) {
                          showDialog(context: context, builder: (context) {
                            return Dialog(
                              backgroundColor: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: ItemNotLogged(),
                              ),
                            );
                          });
                          return;
                        }
                        if (Preferences.getUser()?.role == "1") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                  BankSampahScreen(title: 'Bank Air', rwId: 0),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                  AirScreen(),
                            ),
                          );
                        }
                      },
                      image: 'assets/images/air.jpg',
                    ),
                  ) :SizedBox() ,
                ],
              ),
            ),
            SizedBox(height: 16,),
            Padding(padding: EdgeInsets.symmetric(horizontal: 24),child: Row(
              children: [
                (provider.role == '0') ?
                Expanded(
                  child: HomeButton(
                    title: 'Kelola Akun',
                    onTap: () {
                      if (Preferences
                          .token()
                          .isEmpty) {
                        showDialog(context: context, builder: (context) {
                          return Dialog(
                            backgroundColor: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: ItemNotLogged(),
                            ),
                          );
                        });
                        return;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => UserManageScreen(),
                        ),
                      );
                    },
                    image: 'assets/images/user.png',
                  ),) : SizedBox()
              ],
            ))
          ],
        ),
      ),
    );
  }
}
