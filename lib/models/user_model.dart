class User {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String address;
  final DateTime createdAt;
  final String subscriptionType;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.createdAt,
    required this.subscriptionType,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phoneNumber': phoneNumber,
    'address': address,
    'createdAt': createdAt.toIso8601String(),
    'subscriptionType': subscriptionType,
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    name: json['name'],
    email: json['email'],
    phoneNumber: json['phoneNumber'],
    address: json['address'],
    createdAt: DateTime.parse(json['createdAt']),
    subscriptionType: json['subscriptionType'],
  );
}