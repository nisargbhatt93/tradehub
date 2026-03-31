class ReviewModel {
  final String id;
  final String reviewerId;
  final String reviewerName;
  final String reviewerAvatar;
  final String sellerId;
  final String? productId;
  final String? productTitle;
  final double rating;
  final String comment;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.reviewerId,
    required this.reviewerName,
    this.reviewerAvatar = '',
    required this.sellerId,
    this.productId,
    this.productTitle,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'reviewerId': reviewerId,
        'reviewerName': reviewerName,
        'reviewerAvatar': reviewerAvatar,
        'sellerId': sellerId,
        'productId': productId,
        'productTitle': productTitle,
        'rating': rating,
        'comment': comment,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ReviewModel.fromMap(Map<dynamic, dynamic> map) => ReviewModel(
        id: map['id'] ?? '',
        reviewerId: map['reviewerId'] ?? '',
        reviewerName: map['reviewerName'] ?? '',
        reviewerAvatar: map['reviewerAvatar'] ?? '',
        sellerId: map['sellerId'] ?? '',
        productId: map['productId'],
        productTitle: map['productTitle'],
        rating: (map['rating'] ?? 0.0).toDouble(),
        comment: map['comment'] ?? '',
        createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      );
}

class OrderModel {
  final String id;
  final String productId;
  final String productTitle;
  final String productImage;
  final double productPrice;
  final String buyerId;
  final String buyerName;
  final String sellerId;
  final String sellerName;
  final String status;
  final String address;
  final String paymentMethod;
  final double totalAmount;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<OrderEvent> events;

  OrderModel({
    required this.id,
    required this.productId,
    required this.productTitle,
    this.productImage = '',
    required this.productPrice,
    required this.buyerId,
    required this.buyerName,
    required this.sellerId,
    required this.sellerName,
    required this.status,
    required this.address,
    required this.paymentMethod,
    required this.totalAmount,
    required this.createdAt,
    required this.updatedAt,
    this.events = const [],
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'productId': productId,
        'productTitle': productTitle,
        'productImage': productImage,
        'productPrice': productPrice,
        'buyerId': buyerId,
        'buyerName': buyerName,
        'sellerId': sellerId,
        'sellerName': sellerName,
        'status': status,
        'address': address,
        'paymentMethod': paymentMethod,
        'totalAmount': totalAmount,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'events': events.map((e) => e.toMap()).toList(),
      };

  factory OrderModel.fromMap(Map<dynamic, dynamic> map) => OrderModel(
        id: map['id'] ?? '',
        productId: map['productId'] ?? '',
        productTitle: map['productTitle'] ?? '',
        productImage: map['productImage'] ?? '',
        productPrice: (map['productPrice'] ?? 0.0).toDouble(),
        buyerId: map['buyerId'] ?? '',
        buyerName: map['buyerName'] ?? '',
        sellerId: map['sellerId'] ?? '',
        sellerName: map['sellerName'] ?? '',
        status: map['status'] ?? '',
        address: map['address'] ?? '',
        paymentMethod: map['paymentMethod'] ?? '',
        totalAmount: (map['totalAmount'] ?? 0.0).toDouble(),
        createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
        updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
        events: (map['events'] as List<dynamic>? ?? [])
            .map((e) => OrderEvent.fromMap(e as Map<dynamic, dynamic>))
            .toList(),
      );

  OrderModel copyWith({String? status, List<OrderEvent>? events, DateTime? updatedAt}) =>
      OrderModel(
        id: id,
        productId: productId,
        productTitle: productTitle,
        productImage: productImage,
        productPrice: productPrice,
        buyerId: buyerId,
        buyerName: buyerName,
        sellerId: sellerId,
        sellerName: sellerName,
        status: status ?? this.status,
        address: address,
        paymentMethod: paymentMethod,
        totalAmount: totalAmount,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        events: events ?? this.events,
      );
}

class OrderEvent {
  final String status;
  final String description;
  final DateTime timestamp;

  OrderEvent({
    required this.status,
    required this.description,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'status': status,
        'description': description,
        'timestamp': timestamp.toIso8601String(),
      };

  factory OrderEvent.fromMap(Map<dynamic, dynamic> map) => OrderEvent(
        status: map['status'] ?? '',
        description: map['description'] ?? '',
        timestamp: DateTime.parse(map['timestamp'] ?? DateTime.now().toIso8601String()),
      );
}
