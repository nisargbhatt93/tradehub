import 'dart:async';
import 'package:flutter/material.dart';
import '../data/models/chat_model.dart';
import '../data/services/hive_service.dart';

class ChatProvider extends ChangeNotifier {
  List<ChatRoomModel> _chatRooms = [];
  bool _isLoading = false;

  List<ChatRoomModel> get chatRooms => _chatRooms;
  bool get isLoading => _isLoading;

  ChatProvider() {
    _loadChatRooms();
  }

  void _loadChatRooms() {
    _isLoading = true;
    notifyListeners();

    _chatRooms = HiveService.getAllChatRooms();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> sendMessage(String roomId, MessageModel message) async {
    final roomIdx = _chatRooms.indexWhere((r) => r.id == roomId);
    if (roomIdx != -1) {
      final room = _chatRooms[roomIdx];
      final updatedMessages = List<MessageModel>.from(room.messages)..add(message);
      
      final updatedRoom = room.copyWith(
        messages: updatedMessages,
        lastActivity: message.timestamp,
        unreadCount: room.unreadCount + 1, // Only if it's the other user
      );

      _chatRooms[roomIdx] = updatedRoom;
      HiveService.saveChatRoom(updatedRoom);
      
      notifyListeners();
    }
  }

  Future<void> markAsRead(String roomId) async {
    final roomIdx = _chatRooms.indexWhere((r) => r.id == roomId);
    if (roomIdx != -1) {
      final room = _chatRooms[roomIdx];
      final updatedMessages = room.messages.map((m) => m.copyWith(isRead: true)).toList();
      
      final updatedRoom = room.copyWith(
        messages: updatedMessages,
        unreadCount: 0,
      );

      _chatRooms[roomIdx] = updatedRoom;
      HiveService.saveChatRoom(updatedRoom);
      
      notifyListeners();
    }
  }

  Future<void> createChatRoom(ChatRoomModel room) async {
    final existingRoom = _chatRooms.firstWhere(
      (r) => r.productId == room.productId && (r.buyerId == room.buyerId || r.sellerId == room.buyerId),
      orElse: () => room, // Return new room if not found
    );

    if (existingRoom.id == room.id) {
      HiveService.saveChatRoom(room);
      _chatRooms = HiveService.getAllChatRooms();
      notifyListeners();
    }
  }

  ChatRoomModel? getChatRoomById(String id) {
    try {
      return _chatRooms.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }
}
