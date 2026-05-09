import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/chat_repository.dart';
import '../../../data/models/message_model.dart';

/// StateNotifier لإدارة حالة الدردشة والرسائل
class ChatViewModel extends StateNotifier<List<MessageModel>> {
  final ChatRepository _chatRepo;

  ChatViewModel(this._chatRepo) : super(_chatRepo.getMessages());

  /// إرسال رسالة جديدة مرتبطة بقائمة محددة
  void sendMessage({
    required String senderId,
    required String text,
    String tierListId = '',
    MessageType type = MessageType.text,
  }) {
    final msg = _chatRepo.sendMessage(
      senderId: senderId,
      text: text,
      tierListId: tierListId,
      type: type,
    );
    state = [...state, msg];
  }

  /// الرسائل (يمكن استخدامه للتحديث الدوري)
  List<MessageModel> getMessages() => state;
}

/// مستودع الدردشة المشترك
final chatRepositoryProvider = Provider<ChatRepository>(
  (ref) => ChatRepository(),
);

/// Riverpod provider
final chatViewModelProvider =
    StateNotifierProvider<ChatViewModel, List<MessageModel>>(
  (ref) => ChatViewModel(ref.watch(chatRepositoryProvider)),
);

/// رسائل مفلترة حسب قائمة Tier محددة
final tierListMessagesProvider =
    Provider.family<List<MessageModel>, String>((ref, tierListId) {
  final allMessages = ref.watch(chatViewModelProvider);
  return allMessages.where((m) => m.tierListId == tierListId).toList();
});
