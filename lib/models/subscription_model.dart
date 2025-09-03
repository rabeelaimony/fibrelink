class Subscription {
  final String id;
  final String name;
  final String nameArabic;
  final double speed;
  final double price;
  final String description;
  final String descriptionArabic;
  final List<String> features;
  final List<String> featuresArabic;
  final bool isPopular;

  const Subscription({
    required this.id,
    required this.name,
    required this.nameArabic,
    required this.speed,
    required this.price,
    required this.description,
    required this.descriptionArabic,
    required this.features,
    required this.featuresArabic,
    this.isPopular = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'nameArabic': nameArabic,
    'speed': speed,
    'price': price,
    'description': description,
    'descriptionArabic': descriptionArabic,
    'features': features,
    'featuresArabic': featuresArabic,
    'isPopular': isPopular,
  };

  factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
    id: json['id'],
    name: json['name'],
    nameArabic: json['nameArabic'],
    speed: json['speed'].toDouble(),
    price: json['price'].toDouble(),
    description: json['description'],
    descriptionArabic: json['descriptionArabic'],
    features: List<String>.from(json['features']),
    featuresArabic: List<String>.from(json['featuresArabic']),
    isPopular: json['isPopular'] ?? false,
  );
}