class AppConstants {
  static const String appName = 'TradeHub';
  static const String appTagline = 'Buy & Sell with Confidence';

  // Hive Box Names
  static const String usersBox = 'users_box';
  static const String productsBox = 'products_box';
  static const String chatRoomsBox = 'chat_rooms_box';
  static const String ordersBox = 'orders_box';
  static const String reviewsBox = 'reviews_box';
  static const String settingsBox = 'settings_box';

  // Settings Keys
  static const String currentUserKey = 'current_user';
  static const String isLoggedInKey = 'is_logged_in';
  static const String isOnboardedKey = 'is_onboarded';

  // Pagination
  static const int productsPerPage = 12;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxTitleLength = 60;
  static const int maxDescriptionLength = 500;
  static const int maxImages = 5;

  // Price limits
  static const double minPrice = 1.0;
  static const double maxPrice = 999999.0;
}

class AppCategories {
  static const List<Map<String, dynamic>> all = [
    {'name': 'Electronics', 'icon': '💻', 'color': 0xFF4ECDC4},
    {'name': 'Fashion', 'icon': '👗', 'color': 0xFFFF6B9D},
    {'name': 'Furniture', 'icon': '🛋️', 'color': 0xFFFFBE0B},
    {'name': 'Books', 'icon': '📚', 'color': 0xFF3A86FF},
    {'name': 'Sports', 'icon': '⚽', 'color': 0xFF06D6A0},
    {'name': 'Vehicles', 'icon': '🚗', 'color': 0xFFFF6B35},
    {'name': 'Home & Garden', 'icon': '🏡', 'color': 0xFF8AC926},
    {'name': 'Toys', 'icon': '🧸', 'color': 0xFFFF595E},
    {'name': 'Music', 'icon': '🎵', 'color': 0xFF9B5DE5},
    {'name': 'Art', 'icon': '🎨', 'color': 0xFFF15BB5},
    {'name': 'Other', 'icon': '📦', 'color': 0xFF8B949E},
  ];

  static List<String> get names => all.map((c) => c['name'] as String).toList();
}

class AppConditions {
  static const List<String> all = [
    'New',
    'Like New',
    'Good',
    'Fair',
    'For Parts',
  ];
}

class OrderStatus {
  static const String pending = 'Pending';
  static const String confirmed = 'Confirmed';
  static const String shipped = 'Shipped';
  static const String delivered = 'Delivered';
  static const String cancelled = 'Cancelled';

  static const List<String> active = [pending, confirmed, shipped, delivered];
}
