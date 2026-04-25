class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? address;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
  });

  UserModel copyWith({String? name, String? phone, String? address}) {
    return UserModel(
      id: id,
      email: email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }
}
