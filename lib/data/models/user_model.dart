class UserModel {
  final String id;
  final String name;
  final String email;
  final String password;
  final String avatar;
  final String bio;
  final String location;
  final double rating;
  final int reviewCount;
  final int totalSales;
  final DateTime joinedAt;
  final bool isVerified;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.avatar = '',
    this.bio = '',
    this.location = '',
    this.rating = 0.0,
    this.reviewCount = 0,
    this.totalSales = 0,
    required this.joinedAt,
    this.isVerified = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'email': email,
        'password': password,
        'avatar': avatar,
        'bio': bio,
        'location': location,
        'rating': rating,
        'reviewCount': reviewCount,
        'totalSales': totalSales,
        'joinedAt': joinedAt.toIso8601String(),
        'isVerified': isVerified,
      };

  factory UserModel.fromMap(Map<dynamic, dynamic> map) => UserModel(
        id: map['id'] ?? '',
        name: map['name'] ?? '',
        email: map['email'] ?? '',
        password: map['password'] ?? '',
        avatar: map['avatar'] ?? '',
        bio: map['bio'] ?? '',
        location: map['location'] ?? '',
        rating: (map['rating'] ?? 0.0).toDouble(),
        reviewCount: map['reviewCount'] ?? 0,
        totalSales: map['totalSales'] ?? 0,
        joinedAt: DateTime.parse(map['joinedAt'] ?? DateTime.now().toIso8601String()),
        isVerified: map['isVerified'] ?? false,
      );

  UserModel copyWith({
    String? name,
    String? avatar,
    String? bio,
    String? location,
    double? rating,
    int? reviewCount,
    int? totalSales,
    bool? isVerified,
  }) =>
      UserModel(
        id: id,
        name: name ?? this.name,
        email: email,
        password: password,
        avatar: avatar ?? this.avatar,
        bio: bio ?? this.bio,
        location: location ?? this.location,
        rating: rating ?? this.rating,
        reviewCount: reviewCount ?? this.reviewCount,
        totalSales: totalSales ?? this.totalSales,
        joinedAt: joinedAt,
        isVerified: isVerified ?? this.isVerified,
      );
}
