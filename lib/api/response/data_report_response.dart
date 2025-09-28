class DataReportResponse {
  final bool error;
  final String message;
  final DataReportResult result;

  DataReportResponse({
    required this.error,
    required this.message,
    required this.result,
  });

  factory DataReportResponse.fromJson(Map<String, dynamic> json) {
    return DataReportResponse(
      error: json['error'],
      message: json['message'],
      result: DataReportResult.fromJson(json['result']),
    );
  }
}

class DataReportResult {
  final List<DataReportItem> data;
  final int currentPage;
  final int total;
  final int lastPage;

  DataReportResult({
    required this.data,
    required this.currentPage,
    required this.total,
    required this.lastPage,
  });

  factory DataReportResult.fromJson(Map<String, dynamic> json) {
    return DataReportResult(
      data: (json['data'] as List)
          .map((e) => DataReportItem.fromJson(e))
          .toList(),
      currentPage: json['current_page'],
      total: json['total'],
      lastPage: json['last_page'],
    );
  }
}

class DataReportItem {
  final int id;
  final String phone;
  final int count;
  final int price;
  final String createdAt;

  DataReportItem({
    required this.id,
    required this.phone,
    required this.count,
    required this.price,
    required this.createdAt,
  });

  factory DataReportItem.fromJson(Map<String, dynamic> json) {
    return DataReportItem(
      id: json['id'],
      phone: json['phone'],
      count: json['count'],
      price: json['price'],
      createdAt: json['created_at'],
    );
  }
}