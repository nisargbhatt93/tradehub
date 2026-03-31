import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Chat List Screen Placeholder', style: AppTextStyles.headlineMedium),
      ),
    );
  }
}
