import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/chat_viewmodel.dart';
import 'chat_room_view.dart';

class ChatListView extends ConsumerWidget {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // هنا محاكاة أسماء المحادثات
    final chats = [
      {'id': 'user1', 'name': 'Ahmed'},
      {'id': 'user2', 'name': 'Sara'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Chats')),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return ListTile(
            title: Text(chat['name']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatRoomView(receiverId: chat['id']!, receiverName: chat['name']!),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
