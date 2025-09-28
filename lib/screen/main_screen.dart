import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:lentera/screen/nav/history_nav_screen.dart';
import 'package:lentera/screen/nav/home_nav_screen.dart';
import 'package:lentera/screen/nav/profile_nav_screen.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    HomeNavScreen(),
    HistoryNavScreen(),
    ProfileNavScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((e) {
      Provider.of<HomeProvider>(context, listen: false).setRole();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: ColorFontUtil.red,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items:  [
          BottomNavigationBarItem(
            icon: Image.asset('assets/images/home_non.png', width: 20,height: 20,),
            activeIcon: Image.asset('assets/images/home_active.png', width: 20,height: 20,),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/images/history_non.png', width: 21,height: 21,),
            activeIcon: Image.asset('assets/images/history_active.png', width: 21,height: 21,),
            label: 'Transaksi',
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/images/profile_non.png', width: 24,height: 24,),
            activeIcon: Image.asset('assets/images/profile_active.png', width: 24,height: 24,),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}
