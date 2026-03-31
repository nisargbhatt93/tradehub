import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/order_provider.dart';
import '../../../core/utils/app_utils.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;

  const OrderTrackingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderProvider>().getOrderById(orderId);

    if (order == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text('Order not found')));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Track Order')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Order #$orderId', style: AppTextStyles.labelMedium),
                          const SizedBox(height: 4),
                          Text(order.productTitle, style: AppTextStyles.headlineLarge),
                          const SizedBox(height: 4),
                          Text(CurrencyUtils.format(order.productPrice), style: AppTextStyles.priceSmall),
                        ],
                      ),
                    ),
                    const Icon(Icons.shopping_bag_outlined, size: 40, color: AppColors.primary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Tracking Timeline', style: AppTextStyles.titleLarge),
            const SizedBox(height: 16),
            ...order.events.reversed.map((event) {
              final isLast = order.events.first == event;
              return IntrinsicHeight(
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: isLast ? AppColors.primary : AppColors.border,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              color: AppColors.border,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(event.status, style: AppTextStyles.titleMedium),
                            const SizedBox(height: 4),
                            Text(event.description, style: AppTextStyles.bodySmall),
                            const SizedBox(height: 4),
                            Text(AppDateUtils.formatDateTime(event.timestamp), style: AppTextStyles.caption),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const Divider(height: 32),
            const Text('Delivery Address', style: AppTextStyles.titleLarge),
            const SizedBox(height: 8),
            Text(order.address, style: AppTextStyles.bodyMedium),
            const SizedBox(height: 24),
            const Text('Payment Details', style: AppTextStyles.titleLarge),
            const SizedBox(height: 8),
            Text('Method: ${order.paymentMethod}', style: AppTextStyles.bodyMedium),
            Text('Total: ${CurrencyUtils.format(order.totalAmount)}', style: AppTextStyles.bodyMedium),
          ],
        ),
      ),
    );
  }
}
