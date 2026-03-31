import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:uuid/uuid.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/review_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../data/models/order_review_model.dart';
import '../../../core/utils/app_utils.dart';

class WriteReviewScreen extends StatefulWidget {
  final String sellerId;
  final String? productId;
  final String? productTitle;

  const WriteReviewScreen({
    super.key,
    required this.sellerId,
    this.productId,
    this.productTitle,
  });

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  double _rating = 5.0;
  final _commentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _handleSubmit() async {
    if (_formKey.currentState?.validate() ?? false) {
      final reviewProvider = context.read<ReviewProvider>();
      final authProvider = context.read<AuthProvider>();
      final currentUser = authProvider.currentUser;

      if (currentUser == null) return;

      final review = ReviewModel(
        id: const Uuid().v4(),
        reviewerId: currentUser.id,
        reviewerName: currentUser.name,
        reviewerAvatar: currentUser.avatar,
        sellerId: widget.sellerId,
        productId: widget.productId,
        productTitle: widget.productTitle,
        rating: _rating,
        comment: _commentController.text,
        createdAt: DateTime.now(),
      );

      await reviewProvider.submitReview(review);
      if (mounted) {
        context.pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Review submitted successfully!')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<ReviewProvider>().isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Write Review')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.productTitle != null) ...[
                Text('Reviewing product: ${widget.productTitle}', style: AppTextStyles.labelMedium),
                const SizedBox(height: 16),
              ],
              Text('How was your experience?', style: AppTextStyles.displayMedium),
              const SizedBox(height: 24),
              Center(
                child: RatingBar.builder(
                  initialRating: 5,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                  itemBuilder: (context, _) => const Icon(Icons.star, color: AppColors.star),
                  onRatingUpdate: (rating) => setState(() => _rating = rating),
                ),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _commentController,
                decoration: const InputDecoration(
                  labelText: 'Your Review',
                  hintText: 'Share your experience with the seller...',
                ),
                maxLines: 5,
                validator: (value) => AppValidators.required(value, 'Review comment'),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: isLoading ? null : _handleSubmit,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Submit Review'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
