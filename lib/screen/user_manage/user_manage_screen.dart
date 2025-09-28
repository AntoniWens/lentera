import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/response/admins_response.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/screen/seperate/item_account.dart';
import 'package:lentera/screen/user_manage/add_user_screen.dart';

class UserManageScreen extends StatefulWidget {
  const UserManageScreen({super.key});

  @override
  State<UserManageScreen> createState() => _UserManageScreenState();
}

class _UserManageScreenState extends State<UserManageScreen> {

  late ApiService _apiService;

  List<Admin> admins = [];

  bool _loading = false;

  Future<void> _admins(
      BuildContext context,
      ) async {
   setState(() {
     _loading = true;
   });
    final response = await _apiService.admins();
   setState(() {
     _loading = false;
   });
    if (response is AdminsResponse) {
      if (!response.error) {
        setState(() {
          admins = response.results;
        });
      }
    }
  }

  Future<void> _deleteUser(
      BuildContext context,
      String id
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await _apiService.deleteAdmin(id);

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
        _admins(context);
      }
    } else {
      if (!context.mounted) return;
      _showSnackBar(response.toString());
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  void initState() {
    _apiService = ApiService();
    WidgetsBinding.instance.addPostFrameCallback((e) {
      _admins(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddUserScreen()));
          if (result != null) {
            _admins(context);
          }
        },
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: ColorFontUtil.red,
      ),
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
                  'Kelola Akun',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ],
            ),
            _loading ? Expanded(child: Center(child: CircularProgressIndicator(color: ColorFontUtil.red,))) : Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: admins.length,
                itemBuilder: (context, index) {
                  return ItemAccount(
                    data: admins[index], onTap: () {

                  }, onDelete: (int id) {
                      Navigator.pop(context);
                      _deleteUser(context, id.toString());
                  },);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
