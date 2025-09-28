class Lapor {
  final int? id;
  final int? orderId;
  final double latitude;
  final double longitude;
  final String note;
  final String address;

  Lapor({
     this.id,
     this.orderId,
    required this.latitude,
    required this.longitude,
    required this.note,
    required this.address,
  });

  factory Lapor.fromJson(Map<String, dynamic> json) {
    return Lapor(
      id: json['id'],
      orderId: json['order_id'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      note: json['note'],
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'latitude': latitude,
      'longitude': longitude,
      'note': note,
      'address': address,
    };
  }
}