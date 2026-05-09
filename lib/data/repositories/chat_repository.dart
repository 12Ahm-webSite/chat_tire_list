import 'dart:async';
import '../models/message_model.dart';
import 'package:uuid/uuid.dart';

/// مستودع الدردشة — مع دعم البث اللحظي (Streams)
class ChatRepository {
  final List<MessageModel> _messages = [];
  final _uuid = const Uuid();
  final _controller = StreamController<List<MessageModel>>.broadcast();

  /// بث الرسائل اللحظي
  Stream<List<MessageModel>> get messagesStream => _controller.stream;

  List<MessageModel> getMessages() => List.unmodifiable(_messages);

  List<MessageModel> getMessagesByTierListId(String tierListId) {
    return _messages.where((m) => m.tierListId == tierListId).toList();
  }

  MessageModel sendMessage({
    required String senderId,
    required String text,
    String tierListId = '',
    MessageType type = MessageType.text,
  }) {
    final msg = MessageModel(
      id: _uuid.v4(),
      senderId: senderId,
      text: text,
      createdAt: DateTime.now(),
      tierListId: tierListId,
      type: type,
    );
    _messages.add(msg);
    _controller.add(List.unmodifiable(_messages));
    return msg;
  }

  void dispose() => _controller.close();
}
