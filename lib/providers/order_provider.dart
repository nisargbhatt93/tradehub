import 'package:flutter/material.dart';
import '../data/models/order_review_model.dart';
import '../data/services/hive_service.dart';

class OrderProvider extends ChangeNotifier {
  List<OrderModel> _orders = [];
  bool _isLoading = false;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;

  OrderProvider() {
    _loadOrders();
  }

  void _loadOrders() {
    _isLoading = true;
    notifyListeners();

    _orders = HiveService.getAllOrders();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> createOrder(OrderModel order) async {
    _isLoading = true;
    notifyListeners();

    // Mock delay
    await Future.delayed(const Duration(seconds: 1));

    HiveService.saveOrder(order);
    _orders = HiveService.getAllOrders(); // Reload
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateOrderStatus(String orderId, String newStatus, String description) async {
    final orderIdx = _orders.indexWhere((o) => o.id == orderId);
    if (orderIdx != -1) {
      final order = _orders[orderIdx];
      final updatedEvents = List<OrderEvent>.from(order.events)
        ..add(OrderEvent(
          status: newStatus,
          description: description,
          timestamp: DateTime.now(),
        ));
      
      final updatedOrder = order.copyWith(
        status: newStatus,
        events: updatedEvents,
        updatedAt: DateTime.now(),
      );

      _orders[orderIdx] = updatedOrder;
      HiveService.saveOrder(updatedOrder);
      
      notifyListeners();
    }
  }

  OrderModel? getOrderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }
}
