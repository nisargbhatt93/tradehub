class MessageModel {
  final String id;
  final String senderId;
  final String senderName;
  final String content;
  final DateTime timestamp;
  final bool isRead;
  final String? productId;
  final String? productTitle;
  final double? productPrice;
  final String? productImage;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.timestamp,
    this.isRead = false,
    this.productId,
    this.productTitle,
    this.productPrice,
    this.productImage,
  });

  bool get isProductCard => productId != null;

  Map<String, dynamic> toMap() => {
        'id': id,
        'senderId': senderId,
        'senderName': senderName,
        'content': content,
        'timestamp': timestamp.toIso8601String(),
        'isRead': isRead,
        'productId': productId,
        'productTitle': productTitle,
        'productPrice': productPrice,
        'productImage': productImage,
      };

  factory MessageModel.fromMap(Map<dynamic, dynamic> map) => MessageModel(
        id: map['id'] ?? '',
        senderId: map['senderId'] ?? '',
        senderName: map['senderName'] ?? '',
        content: map['content'] ?? '',
        timestamp: DateTime.parse(map['timestamp'] ?? DateTime.now().toIso8601String()),
        isRead: map['isRead'] ?? false,
        productId: map['productId'],
        productTitle: map['productTitle'],
        productPrice: map['productPrice']?.toDouble(),
        productImage: map['productImage'],
      );

  MessageModel copyWith({bool? isRead}) => MessageModel(
        id: id,
        senderId: senderId,
        senderName: senderName,
        content: content,
        timestamp: timestamp,
        isRead: isRead ?? this.isRead,
        productId: productId,
        productTitle: productTitle,
        productPrice: productPrice,
        productImage: productImage,
      );
}

class ChatRoomModel {
  final String id;
  final String buyerId;
  final String buyerName;
  final String buyerAvatar;
  final String sellerId;
  final String sellerName;
  final String sellerAvatar;
  final String productId;
  final String productTitle;
  final String productImage;
  final double productPrice;
  final List<MessageModel> messages;
  final DateTime lastActivity;
  final int unreadCount;

  ChatRoomModel({
    required this.id,
    required this.buyerId,
    required this.buyerName,
    this.buyerAvatar = '',
    required this.sellerId,
    required this.sellerName,
    this.sellerAvatar = '',
    required this.productId,
    required this.productTitle,
    this.productImage = '',
    required this.productPrice,
    this.messages = const [],
    required this.lastActivity,
    this.unreadCount = 0,
  });

  String getOtherUserId(String currentUserId) =>
      currentUserId == buyerId ? sellerId : buyerId;

  String getOtherUserName(String currentUserId) =>
      currentUserId == buyerId ? sellerName : buyerName;

  String getOtherUserAvatar(String currentUserId) =>
      currentUserId == buyerId ? sellerAvatar : buyerAvatar;

  String get lastMessage =>
      messages.isEmpty ? 'No messages yet' : messages.last.content;

  Map<String, dynamic> toMap() => {
        'id': id,
        'buyerId': buyerId,
        'buyerName': buyerName,
        'buyerAvatar': buyerAvatar,
        'sellerId': sellerId,
        'sellerName': sellerName,
        'sellerAvatar': sellerAvatar,
        'productId': productId,
        'productTitle': productTitle,
        'productImage': productImage,
        'productPrice': productPrice,
        'messages': messages.map((m) => m.toMap()).toList(),
        'lastActivity': lastActivity.toIso8601String(),
        'unreadCount': unreadCount,
      };

  factory ChatRoomModel.fromMap(Map<dynamic, dynamic> map) => ChatRoomModel(
        id: map['id'] ?? '',
        buyerId: map['buyerId'] ?? '',
        buyerName: map['buyerName'] ?? '',
        buyerAvatar: map['buyerAvatar'] ?? '',
        sellerId: map['sellerId'] ?? '',
        sellerName: map['sellerName'] ?? '',
        sellerAvatar: map['sellerAvatar'] ?? '',
        productId: map['productId'] ?? '',
        productTitle: map['productTitle'] ?? '',
        productImage: map['productImage'] ?? '',
        productPrice: (map['productPrice'] ?? 0.0).toDouble(),
        messages: (map['messages'] as List<dynamic>? ?? [])
            .map((m) => MessageModel.fromMap(m as Map<dynamic, dynamic>))
            .toList(),
        lastActivity: DateTime.parse(map['lastActivity'] ?? DateTime.now().toIso8601String()),
        unreadCount: map['unreadCount'] ?? 0,
      );

  ChatRoomModel copyWith({
    List<MessageModel>? messages,
    DateTime? lastActivity,
    int? unreadCount,
  }) =>
      ChatRoomModel(
        id: id,
        buyerId: buyerId,
        buyerName: buyerName,
        buyerAvatar: buyerAvatar,
        sellerId: sellerId,
        sellerName: sellerName,
        sellerAvatar: sellerAvatar,
        productId: productId,
        productTitle: productTitle,
        productImage: productImage,
        productPrice: productPrice,
        messages: messages ?? this.messages,
        lastActivity: lastActivity ?? this.lastActivity,
        unreadCount: unreadCount ?? this.unreadCount,
      );
}
