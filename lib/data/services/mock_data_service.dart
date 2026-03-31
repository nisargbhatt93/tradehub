import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import '../models/product_model.dart';
import '../models/chat_model.dart';
import '../models/order_review_model.dart';
import 'hive_service.dart';

class MockDataService {
  static const _uuid = Uuid();

  static void seedData() {
    final users = _createUsers();
    final products = _createProducts(users);
    
    // Always update products to ensure images are loaded
    for (final p in products) HiveService.saveProduct(p);

    if (HiveService.isSeeded) return;

    for (final u in users) HiveService.saveUser(u);

    final chatRooms = _createChatRooms(users, products);
    for (final c in chatRooms) HiveService.saveChatRoom(c);

    final reviews = _createReviews(users);
    for (final r in reviews) HiveService.saveReview(r);

    HiveService.markSeeded();
  }

  static List<UserModel> _createUsers() => [
        UserModel(
          id: 'user_001',
          name: 'Arjun Sharma',
          email: 'arjun@test.com',
          password: 'password123',
          avatar: '',
          bio: '📱 Tech enthusiast selling quality electronics. Fast replies!',
          location: 'Mumbai, Maharashtra',
          rating: 4.8,
          reviewCount: 24,
          totalSales: 31,
          joinedAt: DateTime.now().subtract(const Duration(days: 180)),
          isVerified: true,
        ),
        UserModel(
          id: 'user_002',
          name: 'Priya Patel',
          email: 'priya@test.com',
          password: 'password123',
          avatar: '',
          bio: '👗 Fashion lover. Selling luxury brands at honest prices.',
          location: 'Delhi, NCR',
          rating: 4.6,
          reviewCount: 18,
          totalSales: 22,
          joinedAt: DateTime.now().subtract(const Duration(days: 120)),
          isVerified: true,
        ),
        UserModel(
          id: 'user_003',
          name: 'Rahul Kumar',
          email: 'rahul@test.com',
          password: 'password123',
          avatar: '',
          bio: '🏠 Clearing out old furniture. Everything must go!',
          location: 'Bangalore, Karnataka',
          rating: 4.3,
          reviewCount: 9,
          totalSales: 12,
          joinedAt: DateTime.now().subtract(const Duration(days: 60)),
          isVerified: false,
        ),
        UserModel(
          id: 'user_004',
          name: 'Sneha Reddy',
          email: 'sneha@test.com',
          password: 'password123',
          avatar: '',
          bio: '📚 Book lover. Selling my collection for good homes!',
          location: 'Hyderabad, Telangana',
          rating: 4.9,
          reviewCount: 32,
          totalSales: 45,
          joinedAt: DateTime.now().subtract(const Duration(days: 300)),
          isVerified: true,
        ),
        UserModel(
          id: 'user_005',
          name: 'Vikram Singh',
          email: 'vikram@test.com',
          password: 'password123',
          avatar: '',
          bio: '🎵 Musician selling instruments. All tested & working.',
          location: 'Pune, Maharashtra',
          rating: 4.5,
          reviewCount: 14,
          totalSales: 17,
          joinedAt: DateTime.now().subtract(const Duration(days: 90)),
          isVerified: false,
        ),
      ];

  static List<ProductModel> _createProducts(List<UserModel> users) => [
        ProductModel(
          id: 'prod_001',
          title: 'iPhone 13 Pro Max - 256GB Space Grey',
          description:
              'Selling my iPhone 13 Pro Max in excellent condition. Comes with original box, charger, and case. No scratches, screen is perfect. Battery health 91%. Reason for selling: upgrading to 15 Pro.',
          price: 65000,
          category: 'Electronics',
          images: [
            'https://images.unsplash.com/photo-1632661674596-df8be070a5c5?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[0].id,
          sellerName: users[0].name,
          sellerAvatar: users[0].avatar,
          sellerRating: users[0].rating,
          condition: 'Like New',
          location: 'Mumbai, Maharashtra',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          views: 142,
          isFeatured: true,
        ),
        ProductModel(
          id: 'prod_002',
          title: 'Sony WH-1000XM5 Noise Cancelling Headphones',
          description:
              'Premium Sony headphones with industry-leading noise cancellation. Used for 6 months, perfect working condition. Comes with original carry case and cables. Sound quality is unmatched.',
          price: 22000,
          category: 'Electronics',
          images: [
            'https://images.unsplash.com/photo-1546435770-a3e426bf472b?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[0].id,
          sellerName: users[0].name,
          sellerAvatar: users[0].avatar,
          sellerRating: users[0].rating,
          condition: 'Good',
          location: 'Mumbai, Maharashtra',
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          views: 98,
          isFeatured: false,
        ),
        ProductModel(
          id: 'prod_003',
          title: 'Zara Floral Midi Dress - Size M',
          description:
              'Beautiful Zara floral dress, worn only twice. Perfect for parties and casual outings. Machine washable. Comes from a smoke-free home.',
          price: 2500,
          category: 'Fashion',
          images: [
            'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[1].id,
          sellerName: users[1].name,
          sellerAvatar: users[1].avatar,
          sellerRating: users[1].rating,
          condition: 'Like New',
          location: 'Delhi, NCR',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          views: 67,
          isFeatured: false,
        ),
        ProductModel(
          id: 'prod_004',
          title: 'H&M Winter Jacket - Large / Dark Navy',
          description:
              'Warm H&M puffer jacket, barely used. Perfect for Delhi winters. All zips and buttons work fine. No tears or stains.',
          price: 1800,
          category: 'Fashion',
          images: [
            'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[1].id,
          sellerName: users[1].name,
          sellerAvatar: users[1].avatar,
          sellerRating: users[1].rating,
          condition: 'Good',
          location: 'Delhi, NCR',
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          views: 43,
        ),
        ProductModel(
          id: 'prod_005',
          title: 'IKEA ALEX Drawer Unit - White',
          description:
              'IKEA ALEX drawer unit in white. 5 drawers, all smooth working. Minor scuffs on the bottom from moving. Self-pickup only from Bangalore.',
          price: 4500,
          category: 'Furniture',
          images: [
            'https://images.unsplash.com/photo-1595428774223-ef52624120d2?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[2].id,
          sellerName: users[2].name,
          sellerAvatar: users[2].avatar,
          sellerRating: users[2].rating,
          condition: 'Good',
          location: 'Bangalore, Karnataka',
          createdAt: DateTime.now().subtract(const Duration(days: 7)),
          views: 32,
        ),
        ProductModel(
          id: 'prod_006',
          title: 'Wooden Study Table with Bookshelf',
          description:
              'Solid wood study table with attached bookshelf. Very spacious. 3 years old but very well maintained. Suitable for students and home office setup.',
          price: 6000,
          category: 'Furniture',
          images: [
            'https://images.unsplash.com/photo-1518455027359-f3f8164ba6bd?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[2].id,
          sellerName: users[2].name,
          sellerAvatar: users[2].avatar,
          sellerRating: users[2].rating,
          condition: 'Fair',
          location: 'Bangalore, Karnataka',
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          views: 55,
        ),
        ProductModel(
          id: 'prod_007',
          title: 'Harry Potter Complete Series (7 Books)',
          description:
              'Complete Harry Potter series by J.K. Rowling, original Bloomsbury edition. All books in excellent condition, no torn pages. A must-have for any book lover!',
          price: 1200,
          category: 'Books',
          images: [
            'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[3].id,
          sellerName: users[3].name,
          sellerAvatar: users[3].avatar,
          sellerRating: users[3].rating,
          condition: 'Good',
          location: 'Hyderabad, Telangana',
          createdAt: DateTime.now().subtract(const Duration(hours: 12)),
          views: 89,
          isFeatured: true,
        ),
        ProductModel(
          id: 'prod_008',
          title: 'Clean Code by Robert C. Martin',
          description:
              'Classic programming book by Uncle Bob. Lightly used, no highlights. Perfect for software developers looking to improve their craft.',
          price: 400,
          category: 'Books',
          images: [
            'https://images.unsplash.com/photo-1589998059171-988d887df646?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[3].id,
          sellerName: users[3].name,
          sellerAvatar: users[3].avatar,
          sellerRating: users[3].rating,
          condition: 'Like New',
          location: 'Hyderabad, Telangana',
          createdAt: DateTime.now().subtract(const Duration(days: 4)),
          views: 28,
        ),
        ProductModel(
          id: 'prod_009',
          title: 'Yamaha Acoustic Guitar F310',
          description:
              'Yamaha F310 acoustic guitar in great condition. Perfect for beginners and intermediate players. Comes with bag and extra set of strings. Warm sound, well maintained.',
          price: 8500,
          category: 'Music',
          images: [
            'https://images.unsplash.com/photo-1550291652-6ea9114a47b1?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[4].id,
          sellerName: users[4].name,
          sellerAvatar: users[4].avatar,
          sellerRating: users[4].rating,
          condition: 'Good',
          location: 'Pune, Maharashtra',
          createdAt: DateTime.now().subtract(const Duration(days: 6)),
          views: 74,
          isFeatured: true,
        ),
        ProductModel(
          id: 'prod_010',
          title: 'MacBook Air M2 - 8GB/256GB Silver',
          description:
              'MacBook Air M2 in pristine condition. Used for college work only. Battery cycles: 45. Comes with original charger and box. No scratches. Fast, silent, incredible battery life.',
          price: 85000,
          category: 'Electronics',
          images: [
            'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[0].id,
          sellerName: users[0].name,
          sellerAvatar: users[0].avatar,
          sellerRating: users[0].rating,
          condition: 'Like New',
          location: 'Mumbai, Maharashtra',
          createdAt: DateTime.now().subtract(const Duration(hours: 6)),
          views: 203,
          isFeatured: true,
        ),
        ProductModel(
          id: 'prod_011',
          title: 'Nike Air Max 270 - Size 10 / White',
          description:
              'Nike Air Max 270 sneakers in white. Size 10 (US). Worn about 4-5 times, still looks almost new. Selling because wrong size ordered.',
          price: 3200,
          category: 'Fashion',
          images: [
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[1].id,
          sellerName: users[1].name,
          sellerAvatar: users[1].avatar,
          sellerRating: users[1].rating,
          condition: 'Like New',
          location: 'Delhi, NCR',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          views: 116,
        ),
        ProductModel(
          id: 'prod_012',
          title: 'Kindle Paperwhite 11th Gen - 8GB',
          description:
              'Kindle Paperwhite 11th generation, waterproof, 300 PPI display. Includes original case. Perfect for avid readers. Only 3 months old.',
          price: 9000,
          category: 'Electronics',
          images: [
            'https://images.unsplash.com/photo-1589492477829-5e65395b66cc?auto=format&fit=crop&q=80&w=800'
          ],
          sellerId: users[3].id,
          sellerName: users[3].name,
          sellerAvatar: users[3].avatar,
          sellerRating: users[3].rating,
          condition: 'Like New',
          location: 'Hyderabad, Telangana',
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          views: 61,
        ),
      ];

  static List<ChatRoomModel> _createChatRooms(
    List<UserModel> users,
    List<ProductModel> products,
  ) {
    final now = DateTime.now();
    final room1Messages = [
      MessageModel(
        id: _uuid.v4(),
        senderId: users[0].id,
        senderName: users[0].name,
        content: 'Hi! Is the iPhone still available?',
        timestamp: now.subtract(const Duration(hours: 2)),
        isRead: true,
        productId: products[0].id,
        productTitle: products[0].title,
        productPrice: products[0].price,
      ),
      MessageModel(
        id: _uuid.v4(),
        senderId: users[2].id,
        senderName: users[2].name,
        content: 'Yes, it is! Are you interested in buying?',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 55)),
        isRead: true,
      ),
      MessageModel(
        id: _uuid.v4(),
        senderId: users[0].id,
        senderName: users[0].name,
        content: 'Can you do ₹62,000? I can pick up today.',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 30)),
        isRead: true,
      ),
      MessageModel(
        id: _uuid.v4(),
        senderId: users[2].id,
        senderName: users[2].name,
        content: 'Let me think about it. Can you share more photos?',
        timestamp: now.subtract(const Duration(minutes: 45)),
        isRead: false,
      ),
    ];

    return [
      ChatRoomModel(
        id: 'chat_001',
        buyerId: users[2].id,
        buyerName: users[2].name,
        buyerAvatar: users[2].avatar,
        sellerId: users[0].id,
        sellerName: users[0].name,
        sellerAvatar: users[0].avatar,
        productId: products[0].id,
        productTitle: products[0].title,
        productPrice: products[0].price,
        messages: room1Messages,
        lastActivity: now.subtract(const Duration(minutes: 45)),
        unreadCount: 1,
      ),
    ];
  }

  static List<ReviewModel> _createReviews(List<UserModel> users) => [
        ReviewModel(
          id: _uuid.v4(),
          reviewerId: users[2].id,
          reviewerName: users[2].name,
          reviewerAvatar: users[2].avatar,
          sellerId: users[0].id,
          rating: 5.0,
          comment:
              'Excellent seller! Item was exactly as described. Very fast communication and safe packaging. Would buy again!',
          createdAt: DateTime.now().subtract(const Duration(days: 15)),
        ),
        ReviewModel(
          id: _uuid.v4(),
          reviewerId: users[3].id,
          reviewerName: users[3].name,
          reviewerAvatar: users[3].avatar,
          sellerId: users[0].id,
          rating: 4.5,
          comment:
              'Good seller, responsive and honest. Product was in the condition described. Quick delivery.',
          createdAt: DateTime.now().subtract(const Duration(days: 30)),
        ),
        ReviewModel(
          id: _uuid.v4(),
          reviewerId: users[0].id,
          reviewerName: users[0].name,
          reviewerAvatar: users[0].avatar,
          sellerId: users[1].id,
          rating: 5.0,
          comment: 'Amazing! Dress was even better than the photos. Priya is very professional.',
          createdAt: DateTime.now().subtract(const Duration(days: 8)),
        ),
        ReviewModel(
          id: _uuid.v4(),
          reviewerId: users[2].id,
          reviewerName: users[2].name,
          reviewerAvatar: users[2].avatar,
          sellerId: users[3].id,
          rating: 5.0,
          comment:
              'Sneha is the best seller on TradeHub! Books were in perfect condition and delivery was super fast!',
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
      ];
}
