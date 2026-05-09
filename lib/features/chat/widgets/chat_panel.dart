import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/chat_viewmodel.dart';
import '../../profile/viewmodel/progress_viewmodel.dart';
import 'message_bubble.dart';

/// لوحة الدردشة القابلة للدمج — بدون Scaffold
class ChatPanel extends ConsumerStatefulWidget {
  final String tierListId;
  final ScrollController? scrollController; // للـ DraggableScrollableSheet

  const ChatPanel({
    super.key,
    required this.tierListId,
    this.scrollController,
  });

  @override
  ConsumerState<ChatPanel> createState() => _ChatPanelState();
}

class _ChatPanelState extends ConsumerState<ChatPanel> {
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(tierListMessagesProvider(widget.tierListId));

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: widget.scrollController != null
            ? const BorderRadius.vertical(top: Radius.circular(16))
            : null,
      ),
      child: Column(
        children: [
          // ===== مقبض السحب (للهاتف فقط) =====
          if (widget.scrollController != null) ...[
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white38,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 4),
          ],

          // ===== عنوان الدردشة =====
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.white12),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.chat_bubble_outline,
                    color: Colors.white70, size: 18),
                const SizedBox(width: 8),
                const Text(
                  'الدردشة',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                Text(
                  '${messages.length}',
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),

          // ===== قائمة الرسائل =====
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text(
                      'ابدأ المحادثة...',
                      style: TextStyle(color: Colors.white30),
                    ),
                  )
                : ListView.builder(
                    controller: widget.scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      return MessageBubble(
                        text: msg.text,
                        isMe: msg.senderId == 'user123',
                        type: msg.type,
                      );
                    },
                  ),
          ),

          // ===== حقل الإرسال =====
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Colors.white12)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'اكتب رسالة...',
                      hintStyle: const TextStyle(color: Colors.white30),
                      filled: true,
                      fillColor: Colors.white10,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton(
                  icon: const Icon(Icons.send_rounded, color: Colors.blueAccent),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    ref.read(chatViewModelProvider.notifier).sendMessage(
          senderId: 'user123',
          text: text,
          tierListId: widget.tierListId,
        );
    ref.read(progressViewModelProvider.notifier).recordMessage();
    _messageController.clear();
  }
}
