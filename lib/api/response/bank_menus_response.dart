import 'package:lentera/api/model/product.dart';

class BankMenusResponse {
  bool error;
  String message;
  List<BankMenu> results;

  BankMenusResponse({
    required this.error,
    required this.message,
    required this.results
  });

  factory BankMenusResponse.fromJson(Map<String, dynamic> json) => BankMenusResponse(
      error: json["error"],
      message: json["message"],
    results:  List<BankMenu>.from(json['result'].map((e) => BankMenu.fromJson(e))),
  );

  Map<String, dynamic> toJson() => {
    "error": error,
    "message": message,
    'result':List<dynamic>.from(results.map((e) => e.toJson())),
  };
}

class BankMenu {

  String name;
  int id;

  BankMenu({required this.name, required this.id});

  factory BankMenu.fromJson(Map<String, dynamic> json) => BankMenu(
      name: json['name'],
      id: json['id'],
  );

  Map<String,dynamic> toJson() => {
    'id': id,
    'name': name,
  };
}
