import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';
import '../models/product_model.dart';
import '../models/chat_model.dart';
import '../models/order_review_model.dart';
import '../../core/constants/app_constants.dart';

class HiveService {
  static late Box _usersBox;
  static late Box _productsBox;
  static late Box _chatRoomsBox;
  static late Box _ordersBox;
  static late Box _reviewsBox;
  static late Box _settingsBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    _usersBox = await Hive.openBox(AppConstants.usersBox);
    _productsBox = await Hive.openBox(AppConstants.productsBox);
    _chatRoomsBox = await Hive.openBox(AppConstants.chatRoomsBox);
    _ordersBox = await Hive.openBox(AppConstants.ordersBox);
    _reviewsBox = await Hive.openBox(AppConstants.reviewsBox);
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
  }

  // ─── USERS ────────────────────────────────────────────────────────────────
  static void saveUser(UserModel user) => _usersBox.put(user.id, user.toMap());

  static UserModel? getUser(String id) {
    final data = _usersBox.get(id);
    if (data == null) return null;
    return UserModel.fromMap(data as Map<dynamic, dynamic>);
  }

  static UserModel? getUserByEmail(String email) {
    for (final key in _usersBox.keys) {
      final data = _usersBox.get(key) as Map<dynamic, dynamic>;
      if (data['email'] == email) return UserModel.fromMap(data);
    }
    return null;
  }

  static List<UserModel> getAllUsers() {
    return _usersBox.values
        .map((v) => UserModel.fromMap(v as Map<dynamic, dynamic>))
        .toList();
  }

  // ─── PRODUCTS ─────────────────────────────────────────────────────────────
  static void saveProduct(ProductModel product) =>
      _productsBox.put(product.id, product.toMap());

  static ProductModel? getProduct(String id) {
    final data = _productsBox.get(id);
    if (data == null) return null;
    return ProductModel.fromMap(data as Map<dynamic, dynamic>);
  }

  static List<ProductModel> getAllProducts() {
    return _productsBox.values
        .map((v) => ProductModel.fromMap(v as Map<dynamic, dynamic>))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  static void deleteProduct(String id) => _productsBox.delete(id);

  // ─── CHAT ROOMS ───────────────────────────────────────────────────────────
  static void saveChatRoom(ChatRoomModel room) =>
      _chatRoomsBox.put(room.id, room.toMap());

  static ChatRoomModel? getChatRoom(String id) {
    final data = _chatRoomsBox.get(id);
    if (data == null) return null;
    return ChatRoomModel.fromMap(data as Map<dynamic, dynamic>);
  }

  static List<ChatRoomModel> getAllChatRooms() {
    return _chatRoomsBox.values
        .map((v) => ChatRoomModel.fromMap(v as Map<dynamic, dynamic>))
        .toList()
      ..sort((a, b) => b.lastActivity.compareTo(a.lastActivity));
  }

  // ─── ORDERS ───────────────────────────────────────────────────────────────
  static void saveOrder(OrderModel order) =>
      _ordersBox.put(order.id, order.toMap());

  static OrderModel? getOrder(String id) {
    final data = _ordersBox.get(id);
    if (data == null) return null;
    return OrderModel.fromMap(data as Map<dynamic, dynamic>);
  }

  static List<OrderModel> getAllOrders() {
    return _ordersBox.values
        .map((v) => OrderModel.fromMap(v as Map<dynamic, dynamic>))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  // ─── REVIEWS ──────────────────────────────────────────────────────────────
  static void saveReview(ReviewModel review) =>
      _reviewsBox.put(review.id, review.toMap());

  static List<ReviewModel> getReviewsForSeller(String sellerId) {
    return _reviewsBox.values
        .map((v) => ReviewModel.fromMap(v as Map<dynamic, dynamic>))
        .where((r) => r.sellerId == sellerId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  static List<ReviewModel> getAllReviews() {
    return _reviewsBox.values
        .map((v) => ReviewModel.fromMap(v as Map<dynamic, dynamic>))
        .toList();
  }

  // ─── SETTINGS ─────────────────────────────────────────────────────────────
  static void saveSetting(String key, dynamic value) =>
      _settingsBox.put(key, value);

  static T? getSetting<T>(String key) => _settingsBox.get(key) as T?;

  static bool get isLoggedIn =>
      _settingsBox.get(AppConstants.isLoggedInKey, defaultValue: false);

  static String? get currentUserId =>
      _settingsBox.get(AppConstants.currentUserKey);

  static void setLoggedIn(String userId) {
    _settingsBox.put(AppConstants.isLoggedInKey, true);
    _settingsBox.put(AppConstants.currentUserKey, userId);
  }

  static void logout() {
    _settingsBox.put(AppConstants.isLoggedInKey, false);
    _settingsBox.delete(AppConstants.currentUserKey);
  }

  static bool get isSeeded =>
      _settingsBox.get('is_seeded', defaultValue: false);

  static void markSeeded() => _settingsBox.put('is_seeded', true);
}
