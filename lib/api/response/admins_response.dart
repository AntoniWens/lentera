import 'package:lentera/api/model/product.dart';

class AdminsResponse {
  bool error;
  String message;
  List<Admin> results;

  AdminsResponse({
    required this.error,
    required this.message,
    required this.results
  });

  factory AdminsResponse.fromJson(Map<String, dynamic> json) => AdminsResponse(
      error: json["error"],
      message: json["message"],
    results:  List<Admin>.from(json['result'].map((e) => Admin.fromJson(e))),
  );

  Map<String, dynamic> toJson() => {
    "error": error,
    "message": message,
    'result':List<dynamic>.from(results.map((e) => e.toJson())),
  };
}

class Admin {

  String name;
  String email;
  String phone;
  String rw;
  int rwId;
  int role;
  int id;

  Admin({ required this.name, required this.id, required this.email, required this.phone, required this.role, required this.rw, required this.rwId});

  factory Admin.fromJson(Map<String, dynamic> json) => Admin(
    name: json['u_name'],
      id: json['id'], email: json['email'], phone: json['phone'], role: json['role'],
    rw: json['rw'],
    rwId: json['rw_id'],
  );

  Map<String,dynamic> toJson() => {
    'id': id,
    'email': email,
    'phone': phone,
    'role': role,
    'rw': rw,
    'rw_id': rwId,
    'u_name': name,
  };
}
