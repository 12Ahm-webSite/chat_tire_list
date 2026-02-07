import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/chat_repository.dart';
import '../../../data/models/message_model.dart';

// import '../../data/repositories/chat_repository.dart';
/// StateNotifier لإدارة حالة الدردشة والرسائل
/// يمكن توسيعه لاحقًا ليشمل ميزات مثل المحادثات الجماعية، الوسائط، إلخ.

class ChatViewModel extends StateNotifier<List<MessageModel>> {
  final ChatRepository _chatRepo;

  ChatViewModel(this._chatRepo) : super(_chatRepo.getMessages());

  /// إرسال رسالة جديدة
  void sendMessage(String senderId, String text) {
    final msg = _chatRepo.sendMessage(senderId, text);
    state = [...state, msg];
  }

  /// الحصول على الرسائل (يمكن استخدامه للتحديث الدوري)
  List<MessageModel> getMessages() => state;
}

/// Riverpod provider
final chatViewModelProvider =
    StateNotifierProvider<ChatViewModel, List<MessageModel>>(
        (ref) => ChatViewModel(ChatRepository()));
