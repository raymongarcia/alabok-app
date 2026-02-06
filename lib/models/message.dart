enum MessageSender { user, contact }

enum MessageType { text, giftCard }

class GiftCardDetails {
  const GiftCardDetails({
    required this.senderName,
    required this.item,
  });

  final String senderName;
  final String item;
}

class Message {
  const Message({
    required this.id,
    required this.sender,
    required this.timestamp,
    required this.type,
    this.content,
    this.giftCardDetails,
  });

  final String id;
  final MessageSender sender;
  final String timestamp;
  final MessageType type;
  final String? content;
  final GiftCardDetails? giftCardDetails;

  bool get isFromUser => sender == MessageSender.user;
  bool get isGiftCard => type == MessageType.giftCard;
}
