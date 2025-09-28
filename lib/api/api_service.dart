import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lentera/api/model/data_report.dart';
import 'package:lentera/api/model/lapor.dart';
import 'package:lentera/api/model/order.dart';
import 'package:lentera/api/model/product.dart';
import 'package:lentera/api/model/user.dart';
import 'package:lentera/api/preferences.dart';
import 'package:lentera/api/response/admins_response.dart';
import 'package:lentera/api/response/bank_menus_response.dart';
import 'package:lentera/api/response/data_report_response.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/api/response/login_response.dart';
import 'package:lentera/api/response/order_response.dart';
import 'package:lentera/api/response/orders_response.dart';
import 'package:lentera/api/response/product_response.dart';
import 'package:lentera/api/response/sch_response.dart';
import 'package:lentera/configuration.dart';

class ApiService {
  Map<String, String> _headers = {};

  ApiService() {
    _headers = {
      'Authorization': 'Bearer ${Preferences.token()}',
      'Accept': 'application/json',
      'X-API-KEY': Configuration.xApiKey,
    };
    print("test2504 ${_headers['Authorization']}");
  }

  Future<Object> login(String login, String password) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}auth/login'),
        headers: {'X-API-KEY': Configuration.xApiKey},
        body: {'login': login, 'pin': password},
      );

      if (kDebugMode) {
        print('response login : ${response.body}');
      }
      return LoginResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> register(User user) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}auth/register'),
        headers: {'X-API-KEY': Configuration.xApiKey},
        body: user.toJson(),
      );

      if (kDebugMode) {
        print('response register : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> order(Order order) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}util/order'),
        headers: _headers,
        body: order.toJson(),
      );

      if (kDebugMode) {
        print('response order : ${response.body}');
      }
      return OrderResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> bankMenus() async {
    try {
      final response = await http.get(
        Uri.parse('${Configuration.apiUrl}util/bank-menus'),
        headers: _headers,
      );

      if (kDebugMode) {
        print('response bank-menus : ${response.body}');
      }
      return BankMenusResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> admins() async {
    try {
      final response = await http.get(
        Uri.parse('${Configuration.apiUrl}admin/get'),
        headers: _headers,
      );

      if (kDebugMode) {
        print('response admins : ${response.body}');
      }
      return AdminsResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> addAdmin(String name,String email, String phone, String role,String rwId) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}admin/create'),
        headers: _headers,
        body: {
          'name': name,
          'email': email,
          'phone': phone,
          'role': role,
          'rw_id': rwId,
        }

      );

      if (kDebugMode) {
        print('response create admins : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> deleteAdmin(String id) async {
    try {
      final response = await http.post(
          Uri.parse('${Configuration.apiUrl}admin/delete'),
          headers: _headers,
          body: {
            'id': id,
          }

      );

      if (kDebugMode) {
        print('response delete admins : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> product(int page) async {
    try {
      final response = await http.get(
        Uri.parse('${Configuration.apiUrl}util/products?page=$page'),
        headers: _headers,
      );

      if (kDebugMode) {
        print('response product : ${response.body}');
      }
      return ProductResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> orders(int page) async {
    try {
      print("aa $_headers");
      final response = await http.get(
        Uri.parse('${Configuration.apiUrl}util/orders?page=$page'),
        headers: _headers,
      );

      if (kDebugMode) {
        print('response orders : ${response.body}');
      }
      return OrdersResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> dataReports(int page, int typeBank, int rwId, String sort,String start,String end) async {
    print('${Configuration.apiUrl}util/data-reports?page=$page&type_bank=$typeBank&rw_id=$rwId&sort=$sort&start=$start&end=$end',);
    try {
      final response = await http.get(
        Uri.parse(
          '${Configuration.apiUrl}util/data-reports?page=$page&type_bank=$typeBank&rw_id=$rwId&sort=$sort&start=$start&end=$end',
        ),
        headers: _headers,
      );

      if (kDebugMode) {
        print('response data reports : ${response.body}');
      }
      return DataReportResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> checkUser(BuildContext context) async {
    try {
      final response = await http.get(
        Uri.parse(
          '${Configuration.apiUrl}util/check-user',
        ),
        headers: _headers,
      );

      if (kDebugMode) {
        print('response check-user : ${response.body}');
      }

      if(response.statusCode == 401) {
        Preferences.clear();
      }

      return LoginResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> addDataReport(DataReport dataReport) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}util/add-data-report'),
        headers: _headers,
        body: dataReport.toJson(),
      );

      if (kDebugMode) {
        print('response add data report : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> logout() async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}util/logout'),
        headers: _headers,
      );
      if (kDebugMode) {
        print('response logout : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> changePin(String oldPin, String newPin) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}util/change-pin'),
        headers: _headers,
        body: {'old_pin': oldPin, 'new_pin': newPin},
      );
      if (kDebugMode) {
        print('response change pin : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}auth/forgot-password'),
        headers: _headers,
        body: {'email': email},
      );
      if (kDebugMode) {
        print('response forgot-password : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> deleteProduct(int id) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}util/delete-product/$id'),
        headers: _headers,
      );
      if (kDebugMode) {
        print('response delete : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> updateOrder(int id, int status, String count, String price) async {
    try {
      final response = await http.post(
        Uri.parse('${Configuration.apiUrl}util/update-order/$id'),
        headers: _headers,
        body: {'id': id.toString(), 'status': status.toString(), 'count': count, 'price': price},
      );
      if (kDebugMode) {
        print('response update order : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> changeImage(File files) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse('${Configuration.apiUrl}util/change-image'),
      );
      request.headers.addAll(_headers);

      request.files.add(await http.MultipartFile.fromPath('image', files.path));

      final response = await request.send();
      if (response.statusCode == 200) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return LoginResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else if (response.statusCode == 422) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return LoginResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return 'error';
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> addProduct(File files, Product product) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse('${Configuration.apiUrl}util/add-product'),
      );
      request.headers.addAll(_headers);

      request.files.add(await http.MultipartFile.fromPath('image', files.path));

      request.fields['name'] = product.name.toString();
      request.fields['price'] = product.price.toString();

      final response = await request.send();
      if (response.statusCode == 200) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return DefaultResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else if (response.statusCode == 422) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return DefaultResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return 'error';
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> editProduct(File? files, Product product) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse('${Configuration.apiUrl}util/edit-product'),
      );
      request.headers.addAll(_headers);

      if (files != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image', files.path),
        );
      }
      request.fields['id'] = product.id.toString();
      request.fields['name'] = product.name;
      request.fields['price'] = product.price.toString();

      final response = await request.send();
      if (response.statusCode == 200) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response edit : $responseToString');
        }
        return DefaultResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else if (response.statusCode == 422) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response edit : $responseToString');
        }
        return DefaultResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        if (kDebugMode) {
          print('response edit : $responseToString');
        }
        return 'error';
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> orderLapor(File files, Lapor lapor, int typeBank) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse('${Configuration.apiUrl}util/order-lapor'),
      );
      request.headers.addAll(_headers);

      request.files.add(await http.MultipartFile.fromPath('image', files.path));

      request.fields['type_bank'] = typeBank.toString();
      request.fields['latitude'] = lapor.latitude.toString();
      request.fields['longitude'] = lapor.longitude.toString();
      request.fields['address'] = lapor.address;
      request.fields['note'] = lapor.note;

      final response = await request.send();
      if (response.statusCode == 200) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return DefaultResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else if (response.statusCode == 422) {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        var jsonBody = jsonDecode(responseToString);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return DefaultResponse.fromJson(jsonBody as Map<String, dynamic>);
      } else {
        var responseData = await response.stream.toBytes();
        var responseToString = String.fromCharCodes(responseData);
        if (kDebugMode) {
          print('response add : $responseToString');
        }
        return 'error';
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> createSch(String rwId,String dayOfWeek, String time, String bankId) async {
    try {
      final response = await http.post(
          Uri.parse('${Configuration.apiUrl}sch/create'),
          headers: _headers,
          body: {
            'time': time,
            'day_of_week': dayOfWeek,
            'rw_id': rwId,
            'bank_id': bankId
          }

      );

      if (kDebugMode) {
        print('response create sch : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> updateSch(String id,String dayOfWeek, String time) async {
    try {
      final response = await http.post(
          Uri.parse('${Configuration.apiUrl}sch/update/$id'),
          headers: _headers,
          body: {
            'time': time,
            'day_of_week': dayOfWeek,
          }

      );

      if (kDebugMode) {
        print('response update sch : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> deleteSch(String id) async {
    try {
      final response = await http.post(
          Uri.parse('${Configuration.apiUrl}sch/delete/$id'),
          headers: _headers,


      );

      if (kDebugMode) {
        print('response delete sch : ${response.body}');
      }
      return DefaultResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }

  Future<Object> sch(String rwId) async {
    try {
      final response = await http.get(
        Uri.parse('${Configuration.apiUrl}sch/get/$rwId'),
        headers: _headers,
      );

      if (kDebugMode) {
        print('response sch : ${response.body}');
      }
      return SchResponse.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return e.toString();
    }
  }
}
