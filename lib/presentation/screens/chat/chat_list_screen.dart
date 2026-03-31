import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../providers/chat_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../widgets/chat_list_tile.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    final authProvider = context.read<AuthProvider>();
    final currentUser = authProvider.currentUser;

    if (currentUser == null) {
      return const Scaffold(
        body: Center(child: Text('Please login to see your chats')),
      );
    }

    final chatRooms = chatProvider.chatRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () {}),
        ],
      ),
      body: chatRooms.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chat_bubble_outline, size: 80, color: AppColors.textMuted),
                  SizedBox(height: 16),
                  Text('No messages yet', style: AppTextStyles.bodyMedium),
                  SizedBox(height: 8),
                  Text('Start a conversation with a seller!', style: AppTextStyles.caption),
                ],
              ),
            )
          : ListView.separated(
              itemCount: chatRooms.length,
              separatorBuilder: (context, index) => const Divider(indent: 72),
              itemBuilder: (context, index) {
                final room = chatRooms[index];
                return ChatListTile(
                  room: room,
                  currentUserId: currentUser.id,
                  onTap: () => context.push('/chat/${room.id}'),
                );
              },
            ),
    );
  }
}
