import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/chat_viewmodel.dart';
import '../widgets/message_bubble.dart';

class ChatRoomView extends ConsumerStatefulWidget {
  final String receiverId;
  final String receiverName;

  const ChatRoomView({super.key, required this.receiverId, required this.receiverName});

  @override
  ConsumerState<ChatRoomView> createState() => _ChatRoomViewState();
}

class _ChatRoomViewState extends ConsumerState<ChatRoomView> {
  final messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chatMessages = ref.watch(chatViewModelProvider);
    final chatVM = ref.watch(chatViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(widget.receiverName)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: chatMessages.length,
              itemBuilder: (context, index) {
                final msg = chatMessages[index];
                return MessageBubble(
                  text: msg.text,
                  isMe: msg.senderId == 'user123', // هنا مفترض ID المستخدم الحالي
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: const InputDecoration(hintText: 'اكتب رسالة...'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    chatVM.sendMessage(senderId: 'user123', text: messageController.text);
                    messageController.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
