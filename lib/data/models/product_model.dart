class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String category;
  final List<String> images;
  final String sellerId;
  final String sellerName;
  final String sellerAvatar;
  final double sellerRating;
  final String condition;
  final String location;
  final DateTime createdAt;
  final int views;
  final bool isSold;
  final bool isFeatured;
  final List<String> tags;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.images,
    required this.sellerId,
    required this.sellerName,
    this.sellerAvatar = '',
    this.sellerRating = 0.0,
    required this.condition,
    required this.location,
    required this.createdAt,
    this.views = 0,
    this.isSold = false,
    this.isFeatured = false,
    this.tags = const [],
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'price': price,
        'category': category,
        'images': images,
        'sellerId': sellerId,
        'sellerName': sellerName,
        'sellerAvatar': sellerAvatar,
        'sellerRating': sellerRating,
        'condition': condition,
        'location': location,
        'createdAt': createdAt.toIso8601String(),
        'views': views,
        'isSold': isSold,
        'isFeatured': isFeatured,
        'tags': tags,
      };

  factory ProductModel.fromMap(Map<dynamic, dynamic> map) => ProductModel(
        id: map['id'] ?? '',
        title: map['title'] ?? '',
        description: map['description'] ?? '',
        price: (map['price'] ?? 0.0).toDouble(),
        category: map['category'] ?? '',
        images: List<String>.from(map['images'] ?? []),
        sellerId: map['sellerId'] ?? '',
        sellerName: map['sellerName'] ?? '',
        sellerAvatar: map['sellerAvatar'] ?? '',
        sellerRating: (map['sellerRating'] ?? 0.0).toDouble(),
        condition: map['condition'] ?? '',
        location: map['location'] ?? '',
        createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
        views: map['views'] ?? 0,
        isSold: map['isSold'] ?? false,
        isFeatured: map['isFeatured'] ?? false,
        tags: List<String>.from(map['tags'] ?? []),
      );

  ProductModel copyWith({
    String? title,
    String? description,
    double? price,
    String? category,
    List<String>? images,
    String? condition,
    String? location,
    int? views,
    bool? isSold,
    bool? isFeatured,
  }) =>
      ProductModel(
        id: id,
        title: title ?? this.title,
        description: description ?? this.description,
        price: price ?? this.price,
        category: category ?? this.category,
        images: images ?? this.images,
        sellerId: sellerId,
        sellerName: sellerName,
        sellerAvatar: sellerAvatar,
        sellerRating: sellerRating,
        condition: condition ?? this.condition,
        location: location ?? this.location,
        createdAt: createdAt,
        views: views ?? this.views,
        isSold: isSold ?? this.isSold,
        isFeatured: isFeatured ?? this.isFeatured,
        tags: tags,
      );
}
