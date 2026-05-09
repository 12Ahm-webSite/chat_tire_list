import 'package:flutter/material.dart';
import '../../../data/models/message_model.dart';

/// فقاعة الرسالة — تدعم أنواع مختلفة من الرسائل
class MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  final MessageType type;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isMe,
    this.type = MessageType.text,
  });

  @override
  Widget build(BuildContext context) {
    // رسائل النظام (إشعارات التصويت)
    if (type == MessageType.voteNotification || type == MessageType.system) {
      return Center(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            style: const TextStyle(color: Colors.white54, fontSize: 11),
          ),
        ),
      );
    }

    // رسائل عادية
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.65,
        ),
        decoration: BoxDecoration(
          color: isMe ? Colors.blueAccent : const Color(0xFF2A2A3E),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }
}
