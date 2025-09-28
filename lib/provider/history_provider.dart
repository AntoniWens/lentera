import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/product.dart';
import 'package:lentera/api/response/orders_response.dart';
import 'package:lentera/api/response/product_response.dart';

class HistoryProvider extends ChangeNotifier {
  bool isLoading = false;
  bool isMaxReached = false;
  EnhancedStatus enhancedStatus = EnhancedStatus.loaded;

  List<OrderData> orders = [];

  Future<void> ordersM(int page) async {
    ApiService apiService = ApiService();
    isLoading = true;
    orders = [];
    notifyListeners();
    isMaxReached = false;
    final response = await apiService.orders(page);
    if (response.runtimeType == OrdersResponse) {
      final resp = response as OrdersResponse;
      if (!resp.error) {
        isLoading = false;
        orders = resp.result.data;
        notifyListeners();
      }
    }
  }

  Future<void> loadMoreOrders(int page) async {
    ApiService apiService = ApiService();
    enhancedStatus = EnhancedStatus.loading;
    notifyListeners();
    final response = await apiService.product(page);
    if (response.runtimeType == OrdersResponse) {
      final resp = response as OrdersResponse;
      if (!resp.error) {
        orders.addAll(resp.result.data);
        enhancedStatus = EnhancedStatus.loaded;
        if (orders.length >= resp.result.total) {
          isMaxReached = true;
          notifyListeners();
        }
        notifyListeners();
      }
    }
  }
}