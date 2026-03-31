import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Search Screen Placeholder', style: AppTextStyles.headlineMedium),
      ),
    );
  }
}
