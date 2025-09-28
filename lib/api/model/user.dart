class User {
  final String name;
  final String email;
  final String role;
  final String phone;
  final String pin;
  final String address;
  final String image;
  final String rwId;

  User({
    required this.name,
    required this.email,
    required this.role,
    required this.phone,
    required this.pin,
    required this.address,
    required this.image,
    required this.rwId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
      role: json['role'],
      phone: json['phone'],
      pin: json['pin'] ?? '', address: json['address'] ??'', image: json['image'] ?? '',
      rwId: json['rw_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'role': role,
      'phone': phone,
      'pin': pin,
      'address':address,
      'image': image,
      'rw_id': rwId,
    };
  }
}

