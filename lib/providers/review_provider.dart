import 'package:flutter/material.dart';
import '../data/models/order_review_model.dart';
import '../data/services/hive_service.dart';

class ReviewProvider extends ChangeNotifier {
  List<ReviewModel> _reviews = [];
  bool _isLoading = false;

  List<ReviewModel> get reviews => _reviews;
  bool get isLoading => _isLoading;

  ReviewProvider() {
    _loadReviews();
  }

  void _loadReviews() {
    _isLoading = true;
    notifyListeners();

    _reviews = HiveService.getAllReviews();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> submitReview(ReviewModel review) async {
    _isLoading = true;
    notifyListeners();

    // Mock delay
    await Future.delayed(const Duration(seconds: 1));

    HiveService.saveReview(review);
    _reviews = HiveService.getAllReviews(); // Reload
    _isLoading = false;
    notifyListeners();
  }

  List<ReviewModel> getReviewsForSeller(String sellerId) {
    return _reviews.where((r) => r.sellerId == sellerId).toList();
  }

  double calculateSellerAverageRating(String sellerId) {
    final sellerReviews = getReviewsForSeller(sellerId);
    if (sellerReviews.isEmpty) return 0.0;
    
    final totalRating = sellerReviews.fold(0.0, (sum, review) => sum + review.rating);
    return totalRating / sellerReviews.length;
  }
}
