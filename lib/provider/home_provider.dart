import 'package:flutter/cupertino.dart';
import 'package:lentera/api/preferences.dart';

class HomeProvider extends ChangeNotifier {
  String role = '1';

  void setRole() {
    role = Preferences.getUser()?.role ?? '1';
    print(Preferences.getUser()?.role);
    notifyListeners();
  }
}