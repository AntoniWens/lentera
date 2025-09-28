import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/product.dart';
import 'package:lentera/api/response/product_response.dart';

class ProductProvider extends ChangeNotifier {
  bool isLoading = false;
  bool isMaxReached = false;
  EnhancedStatus enhancedStatus = EnhancedStatus.loaded;

  List<Product> products = [];



  Future<void> productsM(int page) async {
    ApiService apiService = ApiService();
    isLoading = true;
    products = [];
    notifyListeners();
    isMaxReached = false;
    final response = await apiService.product(page);
    if (response.runtimeType == ProductResponse) {
      final resp = response as ProductResponse;
      if (!resp.error) {
        isLoading = false;
        products = resp.result.results;
        notifyListeners();
      }
    }
  }

  Future<void> loadMoreProducts(int page) async {
    ApiService apiService = ApiService();
    enhancedStatus = EnhancedStatus.loading;
    notifyListeners();
    final response = await apiService.product(page);
    if (response.runtimeType == ProductResponse) {
      final resp = response as ProductResponse;
      if (!resp.error) {
        products.addAll(resp.result.results);
        enhancedStatus = EnhancedStatus.loaded;
        if (products.length >= resp.result.total) {
          isMaxReached = true;
          notifyListeners();
        }
        notifyListeners();
      }
    }
  }
}