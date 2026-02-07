import '../models/message_model.dart';
import 'package:uuid/uuid.dart';

class ChatRepository {
  final List<MessageModel> _messages = [];
  final _uuid = const Uuid();

  List<MessageModel> getMessages() => _messages;

  MessageModel sendMessage(String senderId, String text) {
    final msg = MessageModel(
      id: _uuid.v4(),
      senderId: senderId,
      text: text,
      createdAt: DateTime.now(),
    );
    _messages.add(msg);
    return msg;
  }
}
