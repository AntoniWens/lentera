class DataReport {

  final int typeBank;
  final String phone;
  final int rwId;
  final int count;
  final int price;

  DataReport({
    required this.typeBank,
    required this.phone,
    required this.rwId,
    required this.count,
    required this.price,
  });

  factory DataReport.fromJson(Map<String, dynamic> json) {
    return DataReport(
      rwId: json['rw_id'],
      typeBank: json['type_bank'],
      phone: json['phone'],
      count: json['count'],
      price: json['price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rw_id': rwId.toString(),
      'type_bank': typeBank.toString(),
      'phone': phone,
      'count': count.toString(),
      'price': price.toString(),
    };
  }
}

