import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/product.dart';
import 'package:lentera/api/response/data_report_response.dart';
import 'package:lentera/api/response/product_response.dart';

class JelantahProvider extends ChangeNotifier {
  bool isLoading = false;
  bool isMaxReached = false;
  EnhancedStatus enhancedStatus = EnhancedStatus.loaded;

  List<DataReportItem> dataReports = [];



  String sort = 'DESC';
  String start = '';
  String end = '';

  void setSort(String value) {
    sort = value;
    notifyListeners();
  }

  void setStart(String value) {
    start = value;
    notifyListeners();
  }

  void setEnd(String value) {
    end = value;
    notifyListeners();
  }


  void clear() {
    sort = 'DESC';
    start = '';
    end = '';
    notifyListeners();
  }

  Future<void> dataReportM(int page,int typeBank,int rwId) async {
    ApiService apiService = ApiService();
    isLoading = true;
    dataReports.clear();
    notifyListeners();
    isMaxReached = false;
    final response = await apiService.dataReports(page, typeBank, rwId,sort,start,end);
    if (response.runtimeType == DataReportResponse) {
      final resp = response as DataReportResponse;
      if (!resp.error) {
        isLoading = false;
        dataReports = resp.result.data;
        notifyListeners();
      }
    }
  }

  Future<void> loadMoreDataReport(int page, int typeBank, int rwId) async {
    ApiService apiService = ApiService();
    enhancedStatus = EnhancedStatus.loading;
    notifyListeners();
    final response = await apiService.dataReports(page, typeBank, rwId,sort,start,end);
    if (response.runtimeType == DataReportResponse) {
      final resp = response as DataReportResponse;
      if (!resp.error) {
        dataReports.addAll(resp.result.data);
        enhancedStatus = EnhancedStatus.loaded;
        if (dataReports.length >= resp.result.total) {
          isMaxReached = true;
          notifyListeners();
        }
        notifyListeners();
      }
    }
  }
}