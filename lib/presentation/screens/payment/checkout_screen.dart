import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../providers/product_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/order_provider.dart';
import '../../../data/models/order_review_model.dart';
import '../../../core/utils/app_utils.dart';

class CheckoutScreen extends StatefulWidget {
  final String productId;

  const CheckoutScreen({super.key, required this.productId});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _addressController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _paymentMethod = 'Credit / Debit Card';

  Future<void> _handlePayment() async {
    if (_formKey.currentState?.validate() ?? false) {
      final productProvider = context.read<ProductProvider>();
      final authProvider = context.read<AuthProvider>();
      final orderProvider = context.read<OrderProvider>();

      final product = productProvider.getProductById(widget.productId);
      final user = authProvider.currentUser;

      if (product == null || user == null) return;

      final orderId = 'order_${DateTime.now().millisecondsSinceEpoch}';
      final order = OrderModel(
        id: orderId,
        productId: product.id,
        productTitle: product.title,
        productImage: product.images.isNotEmpty ? product.images[0] : '',
        productPrice: product.price,
        buyerId: user.id,
        buyerName: user.name,
        sellerId: product.sellerId,
        sellerName: product.sellerName,
        status: OrderStatus.confirmed,
        address: _addressController.text,
        paymentMethod: _paymentMethod,
        totalAmount: product.price + 50, // Product price + mock delivery fee
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        events: [
          OrderEvent(
            status: OrderStatus.pending,
            description: 'Order placed by ${user.name}',
            timestamp: DateTime.now().subtract(const Duration(minutes: 1)),
          ),
          OrderEvent(
            status: OrderStatus.confirmed,
            description: 'Payment successful using $_paymentMethod',
            timestamp: DateTime.now(),
          ),
        ],
      );

      await orderProvider.createOrder(order);
      if (mounted) {
        context.pushReplacement('/payment-success/$orderId');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = context.watch<ProductProvider>().getProductById(widget.productId);

    if (product == null) {
      return Scaffold(appBar: AppBar(), body: const Center(child: Text('Product not found')));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Deliver to', style: AppTextStyles.titleLarge),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  hintText: 'Enter your full delivery address',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                maxLines: 3,
                validator: (value) => AppValidators.required(value, 'Address'),
              ),
            ),
            const Divider(height: 48),
            const Text('Payment Method', style: AppTextStyles.titleLarge),
            const SizedBox(height: 12),
            _PaymentMethodTile(
              title: 'Credit / Debit Card',
              icon: Icons.credit_card,
              isSelected: _paymentMethod == 'Credit / Debit Card',
              onTap: () => setState(() => _paymentMethod = 'Credit / Debit Card'),
            ),
            _PaymentMethodTile(
              title: 'UPI / Net Banking',
              icon: Icons.account_balance_outlined,
              isSelected: _paymentMethod == 'UPI / Net Banking',
              onTap: () => setState(() => _paymentMethod = 'UPI / Net Banking'),
            ),
            _PaymentMethodTile(
              title: 'Cash on Delivery',
              icon: Icons.payments_outlined,
              isSelected: _paymentMethod == 'Cash on Delivery',
              onTap: () => setState(() => _paymentMethod = 'Cash on Delivery'),
            ),
            const Divider(height: 48),
            const Text('Order Summary', style: AppTextStyles.titleLarge),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _SummaryRow(label: 'Item Total', value: CurrencyUtils.format(product.price)),
                  const _SummaryRow(label: 'Delivery Fee', value: '₹ 50'),
                  const _SummaryRow(label: 'Service Fee', value: '₹ 0'),
                  const Divider(height: 24),
                  _SummaryRow(
                    label: 'Total Payable',
                    value: CurrencyUtils.format(product.price + 50),
                    isTotal: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _handlePayment,
              child: const Text('Confirm & Pay'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentMethodTile({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: isSelected ? AppColors.primary : AppColors.textSecondary),
      title: Text(title, style: TextStyle(color: isSelected ? AppColors.textPrimary : AppColors.textSecondary)),
      trailing: Radio<bool>(
        value: true,
        groupValue: isSelected,
        onChanged: (_) => onTap(),
        activeColor: AppColors.primary,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _SummaryRow({required this.label, required this.value, this.isTotal = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: isTotal ? AppTextStyles.titleLarge : AppTextStyles.bodyMedium),
          Text(value, style: isTotal ? AppTextStyles.price : AppTextStyles.titleMedium),
        ],
      ),
    );
  }
}
