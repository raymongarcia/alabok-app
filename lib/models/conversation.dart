enum ConversationType { human, ai }

class Conversation {
  const Conversation({
    required this.id,
    required this.contactName,
    this.contactAvatar,
    required this.lastMessagePreview,
    required this.lastMessageTimestamp,
    required this.type,
  });

  final String id;
  final String contactName;
  final String? contactAvatar;
  final String lastMessagePreview;
  final String lastMessageTimestamp;
  final ConversationType type;
}
