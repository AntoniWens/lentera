import 'package:package_info_plus/package_info_plus.dart';

class Configuration {
  static String _baseUrl = '';
  static String apiUrl = '';
  static String productUrl = '';
  static String laporUrl = '';
  static String profileUrl = '';
  static String xApiKey = '';

  static Future<void> current() async {
    final packageInfo = await PackageInfo.fromPlatform();

    switch (packageInfo.packageName) {
      case "com.cleanera.cleanera":
        _baseUrl =  'https://cleanera.antoniwens.my.id/';
       apiUrl = '${_baseUrl}api/';
       xApiKey = 'CezVLXuoixRYwTJNPkS5O8AG10CAo43pypVaP6ycpUakGKmIiGzlZTrGBFtd00vLR0OnT5ovZDGCIWkoPrgb7psVb9ryupK1BQQ84EK4R35Wr3xkSnjsxcLpGqwTTEqe';
        productUrl = '${_baseUrl}storage/images/product/';
        laporUrl = '${_baseUrl}storage/images/lapor/';
        profileUrl = '${_baseUrl}storage/images/profile/';
        break;
      case "com.cleanera.cleanera.debug":
        _baseUrl =  'http://10.0.2.2:8000/';
        apiUrl = '${_baseUrl}api/';
        xApiKey = 'CezVLXuoixRYwTJNPkS5O8AG10CAo43pypVaP6ycpUakGKmIiGzlZTrGBFtd00vLR0OnT5ovZDGCIWkoPrgb7psVb9ryupK1BQQ84EK4R35Wr3xkSnjsxcLpGqwTTEqe';
        productUrl = '${_baseUrl}storage/images/product/';
        laporUrl = '${_baseUrl}storage/images/lapor/';
        profileUrl = '${_baseUrl}storage/images/profile/';
        break;

      default:
        break;
    }
  }
}
