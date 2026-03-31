import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/product_provider.dart';
import '../../../providers/order_provider.dart';
import '../../../providers/review_provider.dart';
import '../../../core/utils/app_utils.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final productProvider = context.watch<ProductProvider>();
    final orderProvider = context.watch<OrderProvider>();
    final reviewProvider = context.watch<ReviewProvider>();

    final user = authProvider.currentUser;

    if (user == null) {
      return const Scaffold(body: Center(child: Text('User not found')));
    }

    final myListings = productProvider.products.where((p) => p.sellerId == user.id).toList();
    final myOrders = orderProvider.orders.where((o) => o.buyerId == user.id).toList();
    final sellerReviews = reviewProvider.getReviewsForSeller(user.id);
    final avgRating = reviewProvider.calculateSellerAverageRating(user.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.surface,
                  child: const Icon(Icons.person, size: 40, color: AppColors.textMuted),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name, style: AppTextStyles.displayMedium),
                      const SizedBox(height: 4),
                      Text(user.email, style: AppTextStyles.bodyMedium),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: AppColors.star),
                          const SizedBox(width: 4),
                          Text(avgRating.toStringAsFixed(1), style: AppTextStyles.labelMedium),
                          const SizedBox(width: 4),
                          Text('(${sellerReviews.length} reviews)', style: AppTextStyles.caption),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _ProfileStatCard(
              title: 'My Listings',
              count: myListings.length,
              onTap: () => context.push('/my-listings'),
            ),
            const SizedBox(height: 16),
            _ProfileStatCard(
              title: 'My Orders',
              count: myOrders.length,
              onTap: () {
                // Navigate to My Orders
              },
            ),
            const Divider(height: 48),
            const Text('Personal Information', style: AppTextStyles.titleLarge),
            const SizedBox(height: 12),
            _InfoTile(label: 'Location', value: user.location.isNotEmpty ? user.location : 'Not set'),
            _InfoTile(label: 'Bio', value: user.bio.isNotEmpty ? user.bio : 'No bio added'),
            _InfoTile(label: 'Joined', value: AppDateUtils.formatDate(user.joinedAt)),
            const Divider(height: 48),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Reviews', style: AppTextStyles.titleLarge),
                TextButton(onPressed: () {}, child: const Text('View All')),
              ],
            ),
            const SizedBox(height: 12),
            if (sellerReviews.isEmpty)
              const Center(child: Text('No reviews yet', style: AppTextStyles.bodySmall))
            else
              ...sellerReviews.take(3).map((review) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(review.reviewerName, style: AppTextStyles.titleMedium),
                            Row(
                              children: [
                                const Icon(Icons.star, size: 14, color: AppColors.star),
                                const SizedBox(width: 4),
                                Text(review.rating.toString(), style: AppTextStyles.labelMedium),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(review.comment, style: AppTextStyles.bodySmall),
                        const SizedBox(height: 4),
                        Text(AppDateUtils.formatDate(review.createdAt), style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () {
                authProvider.logout();
                context.go('/login');
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  final String title;
  final int count;
  final VoidCallback onTap;

  const _ProfileStatCard({required this.title, required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: AppTextStyles.titleLarge),
              Row(
                children: [
                  Text(count.toString(), style: AppTextStyles.headlineLarge),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.labelMedium),
          const SizedBox(height: 4),
          Text(value, style: AppTextStyles.titleMedium),
        ],
      ),
    );
  }
}
