class Order {
  final int? id;
  final int typeBank;
  final int typeOrder;
  final int? userId;
  final int count;
  final int price;
  final int rwId;

  Order({
    this.id,
    required this.typeBank,
    required this.typeOrder,
    this.userId,
    required this.count,
    required this.price,required this.rwId
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as int,
      typeBank: json['type_bank'] as int,
      typeOrder: json['type_order'] as int,
      userId: json['user_id'] as int,
      count: json['count'] as int,
      price: json['price'] as int,
      rwId: json['rw_id']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id.toString(),
      'type_bank': typeBank.toString(),
      'type_order': typeOrder.toString(),
      'user_id': userId.toString(),
      'count': count.toString(),
      'price': price.toString(),
      'rw_id': rwId.toString()
    };
  }
}

