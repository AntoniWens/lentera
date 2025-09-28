class OrdersResponse {
  final bool error;
  final String message;
  final OrdersResult result;

  OrdersResponse({
    required this.error,
    required this.message,
    required this.result,
  });

  factory OrdersResponse.fromJson(Map<String, dynamic> json) {
    return OrdersResponse(
      error: json['error'],
      message: json['message'],
      result: OrdersResult.fromJson(json['result']),
    );
  }
}

class OrdersResult {
  final List<OrderData> data;
  final int currentPage;
  final int total;
  final int lastPage;

  OrdersResult({
    required this.data,
    required this.currentPage,
    required this.total,
    required this.lastPage,
  });

  factory OrdersResult.fromJson(Map<String, dynamic> json) {
    return OrdersResult(
      data: (json['data'] as List)
          .map((e) => OrderData.fromJson(e))
          .toList(),
      currentPage: json['current_page'],
      total: json['total'],
      lastPage: json['last_page'],
    );
  }
}

class OrderData {
  final int id;
  final int typeBank;
  final int typeOrder;
  final int count;
  final int price;
  final int status;
  final String phone;
  final String name;
  final String? rw;
  final String createdAt;
  final LaporData? lapor;

  OrderData({
    required this.id,
    required this.typeBank,
    required this.typeOrder,
    required this.count,
    required this.price,
    required this.status,
    required this.lapor,
    required this.createdAt,
    required this.name,
    required this.phone,
    required this.rw
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      id: json['id'],
      typeBank: json['type_bank'],
      typeOrder: json['type_order'],
      count: json['count'],
      price: json['price'],
      status: json['status'],
      name: json['name'],
      phone: json['phone'],
      rw: json['rw'],
      lapor: json['lapor'] != null ? LaporData.fromJson(json['lapor']) : null, createdAt: json['created_at'],
    );
  }
}

class LaporData {
  final int id;
  final String note;
  final String latitude;
  final String longitude;
  final String address;
  final String image;

  LaporData({
    required this.id,
    required this.note,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.image,
  });

  factory LaporData.fromJson(Map<String, dynamic> json) {
    return LaporData(
      id: json['id'] ?? 0,
      note: json['note'] ??"",
      latitude: json['latitude'] ?? '0.0',
      longitude: json['longitude'] ?? '0.0',
      address: json['address'] ?? '',
      image: json['image'] ?? '',
    );
  }
}