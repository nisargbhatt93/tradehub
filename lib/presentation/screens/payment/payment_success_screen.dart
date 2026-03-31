import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class PaymentSuccessScreen extends StatelessWidget {
  final String orderId;

  const PaymentSuccessScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded, size: 80, color: Colors.white),
              ),
              const SizedBox(height: 32),
              const Text('Payment Successful!', style: AppTextStyles.displayMedium),
              const SizedBox(height: 12),
              Text(
                'Your order #$orderId has been placed successfully. You can track it in your profile.',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () => context.go('/home'),
                child: const Text('Back to Home'),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => context.push('/order-tracking/$orderId'),
                child: const Text('Track Order'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
