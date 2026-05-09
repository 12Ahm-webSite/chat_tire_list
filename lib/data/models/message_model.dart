/// أنواع الرسائل
enum MessageType { text, voteNotification, system }

/// نموذج الرسالة — مع ربط بقائمة Tier ونوع الرسالة
class MessageModel {
  final String id;
  final String senderId;
  final String text;
  final DateTime createdAt;
  final String tierListId;
  final MessageType type;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.text,
    required this.createdAt,
    this.tierListId = '',
    this.type = MessageType.text,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'],
      senderId: map['senderId'],
      text: map['text'],
      createdAt: DateTime.parse(map['createdAt']),
      tierListId: map['tierListId'] ?? '',
      type: MessageType.values.firstWhere(
        (e) => e.name == (map['type'] ?? 'text'),
        orElse: () => MessageType.text,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'senderId': senderId,
      'text': text,
      'createdAt': createdAt.toIso8601String(),
      'tierListId': tierListId,
      'type': type.name,
    };
  }
}
