import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Home Screen Placeholder', style: AppTextStyles.headlineMedium),
      ),
    );
  }
}
