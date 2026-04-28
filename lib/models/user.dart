import 'dart:typed_data';

class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final String company;
  final String avatarUrl;
  String? localImagePath;
  Uint8List? webImage;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.company,
    required this.avatarUrl,
    this.localImagePath,
    this.webImage,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      website: json['website'],
      company: json['company']['name'],
      avatarUrl: 'https://i.pravatar.cc/150?u=${json['id']}',
    );
  }
}
