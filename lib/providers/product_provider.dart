import 'package:flutter/material.dart';
import '../data/models/product_model.dart';
import '../data/services/hive_service.dart';

class ProductProvider extends ChangeNotifier {
  List<ProductModel> _products = [];
  bool _isLoading = false;

  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;

  ProductProvider() {
    _loadProducts();
  }

  void _loadProducts() {
    _isLoading = true;
    notifyListeners();

    _products = HiveService.getAllProducts();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addProduct(ProductModel product) async {
    _isLoading = true;
    notifyListeners();

    // Mock delay
    await Future.delayed(const Duration(seconds: 1));
    
    HiveService.saveProduct(product);
    _products = HiveService.getAllProducts(); // Reload
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateProduct(ProductModel product) async {
    HiveService.saveProduct(product);
    _products = HiveService.getAllProducts(); // Reload
    notifyListeners();
  }

  Future<void> deleteProduct(String id) async {
    HiveService.deleteProduct(id);
    _products = HiveService.getAllProducts(); // Reload
    notifyListeners();
  }

  List<ProductModel> filterByCategory(String category) {
    if (category == 'All') return _products;
    return _products.where((p) => p.category == category).toList();
  }

  List<ProductModel> searchProducts(String query) {
    if (query.isEmpty) return _products;
    final lowerQuery = query.toLowerCase();
    return _products.where((p) {
      return p.title.toLowerCase().contains(lowerQuery) ||
          p.description.toLowerCase().contains(lowerQuery) ||
          p.category.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  ProductModel? getProductById(String id) {
    return _products.firstWhere((p) => p.id == id);
  }

  List<ProductModel> getFeaturedProducts() {
    return _products.where((p) => p.isFeatured).toList();
  }
}
