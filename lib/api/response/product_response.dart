import 'package:lentera/api/model/product.dart';

class ProductResponse {
  bool error;
  String message;
  ProductResult result;

  ProductResponse({
    required this.error,
    required this.message,
    required this.result
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) => ProductResponse(
      error: json["error"],
      message: json["message"],
      result: ProductResult.fromJson(json['result'])
  );

  Map<String, dynamic> toJson() => {
    "error": error,
    "message": message,
    'result': result
  };
}

class ProductResult {
  List<Product> results;
  int currentPage;
  int total;
  int lastPage;

  ProductResult({required this.results, required this.currentPage, required this.total, required this.lastPage});

  factory ProductResult.fromJson(Map<String, dynamic> json) => ProductResult(
      results:  List<Product>.from(json['data'].map((e) => Product.fromJson(e))),
      currentPage: json['current_page'],
      total: json['total'],
      lastPage: json['last_page']
  );

  Map<String,dynamic> toJson() => {
    'data':List<dynamic>.from(results.map((e) => e.toJson())),
    'current_page': currentPage,
    'total': total,
    'last_page': lastPage
  };
}
