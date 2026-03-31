import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/product_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/chat_provider.dart';
import '../../../data/models/chat_model.dart';
import '../../../core/utils/app_utils.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  Future<void> _handleContactSeller(BuildContext context) async {
    final authProvider = context.read<AuthProvider>();
    final productProvider = context.read<ProductProvider>();
    final chatProvider = context.read<ChatProvider>();

    final currentUser = authProvider.currentUser;
    final product = productProvider.getProductById(productId);

    if (currentUser == null || product == null) return;

    if (currentUser.id == product.sellerId) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You cannot contact yourself!')),
      );
      return;
    }

    final chatRoomId = 'chat_${currentUser.id}_${product.sellerId}_${product.id}';
    final chatRoom = ChatRoomModel(
      id: chatRoomId,
      buyerId: currentUser.id,
      buyerName: currentUser.name,
      sellerId: product.sellerId,
      sellerName: product.sellerName,
      sellerAvatar: product.sellerAvatar,
      productId: product.id,
      productTitle: product.title,
      productImage: product.images.isNotEmpty ? product.images[0] : '',
      productPrice: product.price,
      lastActivity: DateTime.now(),
    );

    await chatProvider.createChatRoom(chatRoom);
    if (context.mounted) {
      context.push('/chat/$chatRoomId');
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = context.watch<ProductProvider>().getProductById(productId);

    if (product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Product not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [
          IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.favorite_outline), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 300,
              child: product.images.isNotEmpty
                  ? Image.network(product.images[0], fit: BoxFit.cover)
                  : Container(
                      color: AppColors.surface,
                      child: const Icon(Icons.image_outlined, size: 100, color: AppColors.textMuted),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(CurrencyUtils.format(product.price), style: AppTextStyles.price),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(product.condition, style: AppTextStyles.bodySmall),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(product.title, style: AppTextStyles.headlineLarge),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 14, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text(product.location, style: AppTextStyles.bodyMedium),
                      const SizedBox(width: 12),
                      const Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text(AppDateUtils.timeAgo(product.createdAt), style: AppTextStyles.bodyMedium),
                    ],
                  ),
                  const Divider(height: 32),
                  const Text('Description', style: AppTextStyles.titleLarge),
                  const SizedBox(height: 8),
                  Text(product.description, style: AppTextStyles.bodyLarge),
                  const Divider(height: 32),
                  const Text('Seller Information', style: AppTextStyles.titleLarge),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.surface,
                        child: const Icon(Icons.person, color: AppColors.textMuted),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(product.sellerName, style: AppTextStyles.titleMedium),
                            Row(
                              children: [
                                const Icon(Icons.star, size: 14, color: AppColors.star),
                                const SizedBox(width: 4),
                                Text(product.sellerRating.toString(), style: AppTextStyles.labelMedium),
                              ],
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        child: const Text('View Profile'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: AppColors.card,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _handleContactSeller(context),
                icon: const Icon(Icons.chat_bubble_outline),
                label: const Text('Contact Seller'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => context.push('/checkout/${product.id}'),
                icon: const Icon(Icons.shopping_cart_outlined),
                label: const Text('Buy Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
