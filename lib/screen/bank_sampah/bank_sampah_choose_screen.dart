import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/rw.dart';
import 'package:lentera/api/response/bank_menus_response.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:lentera/screen/bank_sampah/admin/bank_sampah_admin_screen.dart';
import 'package:lentera/screen/bank_sampah/admin/rw_screen.dart';
import 'package:lentera/screen/bank_sampah/bank_sampah_screen.dart';
import 'package:provider/provider.dart';

class BankSampahChooseScreen extends StatefulWidget {
  const BankSampahChooseScreen({super.key});

  @override
  State<BankSampahChooseScreen> createState() => _BankSampahAdminScreenState();
}

class _BankSampahAdminScreenState extends State<BankSampahChooseScreen> {

  late ApiService apiService;
  
  List<BankMenu> bankMenus = [];
  bool loading =false;

  Future<void> _bankMenus(
      BuildContext context,
      ) async {

    setState(() {
      loading = true;
    });

    final response = await apiService.bankMenus();

    if (response is BankMenusResponse) {
      if (!response.error) {
        setState(() {
          loading = false;
          bankMenus = response.results;
        });
      }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(onPressed: () {
              Navigator.pop(context);
            }, icon: Image.asset('assets/images/back-button.png', width: 24,height: 24,)),
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorFontUtil.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text('Pilih Bank Sampah', style: TextStyle(
                      fontFamily: ColorFontUtil.limeLight,
                      color: Colors.black,
                      fontSize: 22
                  ),),
                ],
              ),
            ),
            loading ? Expanded(child: Center(child: CircularProgressIndicator(color: ColorFontUtil.red,),)) :Expanded(
              child: MasonryGridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                padding: const EdgeInsets.all(12),
                itemCount: bankMenus.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => BankSampahScreen(title: 'Bank Sampah',rwId: bankMenus[index].id,),
                        ),
                      );
                    },
                    child: SizedBox(
                      height: 80,
                      width: 80,
                      child: Card(
                        elevation: 2,
                        color: ColorFontUtil.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: Text(
                                bankMenus[index].name,
                                style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: Colors.white, fontFamily: ColorFontUtil.poppins),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      )
    );
  }
}
