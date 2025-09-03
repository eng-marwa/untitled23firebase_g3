class AppUser {
  final String id;
  final String email;
  final String displayName;
  final String phone;
  final String address;

  AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.phone,
    required this.address,
  });

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      displayName: map['displayName'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'displayName': displayName,
      'phone': phone,
      'address': address,
    };
  }
}
