import 'package:flutter/material.dart';
import 'package:lentera/api/preferences.dart';
import 'package:lentera/configuration.dart';
import 'package:lentera/provider/air_provider.dart';
import 'package:lentera/provider/history_provider.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:lentera/provider/jelantah_provider.dart';
import 'package:lentera/provider/product_provider.dart';
import 'package:lentera/provider/rw_provider.dart';
import 'package:lentera/screen/main_screen.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MapboxOptions.setAccessToken('pk.eyJ1IjoiYW50b25pejI1MDQiLCJhIjoiY20zYmIxd25wMWZzYjJxcHVxdmk3a3d1MiJ9.MHRgY_sBe9knzrexxdg37Q');
  await Configuration.current();
  await Preferences.init();
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => HomeProvider()),
      ChangeNotifierProvider(create: (_) => HistoryProvider()),
      ChangeNotifierProvider(create: (_) => RwProvider()),
      ChangeNotifierProvider(create: (_) => JelantahProvider()),
      ChangeNotifierProvider(create: (_) => ProductProvider()),
      ChangeNotifierProvider(create: (_) => AirProvider()),
    ],
    child: const MyApp(),
  ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MainScreen(),
      localizationsDelegates: const [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
      ],
    );
  }
}

