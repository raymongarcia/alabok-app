import '../models/conversation.dart';
import '../models/deceased_profile.dart';
import '../models/feed_post.dart';
import '../models/message.dart';
import '../models/product.dart';
import '../models/user.dart';

class MockData {
  MockData._();

  static final User currentUser = User(
    id: '1',
    name: 'Jane Smith',
    email: 'janesmith@gmail.com',
    avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Jane',
    type: UserType.family,
  );

  static final List<DeceasedProfileSummary> deceasedLovedOnes = [
    DeceasedProfileSummary(
      id: 'd1',
      name: 'Peter Smith',
      dateOfBirthOrPassing: 'March 12, 1962',
    ),
    DeceasedProfileSummary(
      id: 'd2',
      name: 'Anna Smith',
      dateOfBirthOrPassing: 'June 15, 1970',
    ),
  ];

  static final DeceasedProfile deceasedProfile = DeceasedProfile(
    id: 'd1',
    name: 'Peter Smith',
    dateOfBirth: 'March 12, 1962',
    dateOfPassing: 'May 6, 2023',
    bio: "You'll be in my heart <3",
    address: '93-C Calle Ampule Street, Mandaluyong City, Metro Manila',
    avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Peter',
    memorialDetails: EventDetails(
      id: 'e1',
      title: 'Memorial',
      date: 'May 5, 2023 - May 5, 2023',
      placeName: 'Chorubery Flower',
      fullAddress: '93-C Calle Ampule Street, Mandaluyong City, Metro Manila',
      createdBy: 'Jane Smith',
    ),
    intermentDetails: EventDetails(
      id: 'e2',
      title: 'Interment',
      date: 'May 8, 2023',
      placeName: 'Hindayawan sa Kalawman',
      fullAddress: 'San Agustin, Mandaluyong City, Metro Manila',
    ),
    events: [
      EventDetails(
        id: 'e3',
        title: '1 year anniversary',
        date: 'May 5, 2024',
        placeName: 'Chorubery Flower',
        fullAddress: '93-C Calle Ampule Street, Mandaluyong City, Metro Manila',
        createdBy: 'Jane Smith',
      ),
    ],
    highlights: List.generate(
      6,
      (i) => Highlight(
        id: 'h${i + 1}',
        imageUrl: 'https://picsum.photos/400/400?random=${i + 1}',
      ),
    ),
    wallMessages: [
      WallMessage(
        id: 'w1',
        content:
            'Thank you for the love, laughter, and memories. You will always be in our hearts.',
      ),
      WallMessage(id: 'w2', content: 'Gone but never forgotten'),
    ],
    followersCount: 310000,
    followingCount: 310000,
    postsCount: 310000,
    donationsReceived: DonationsReceived(flowers: 34, candles: 10, gifts: 0),
    hasDonationFunctionality: true,
  );

  static final List<Conversation> conversations = [
    Conversation(
      id: 'c1',
      contactName: 'Leslie Hawkins',
      contactAvatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Leslie',
      lastMessagePreview: 'You: Sent you a gift card',
      lastMessageTimestamp: '9:40 AM',
      type: ConversationType.human,
    ),
    Conversation(
      id: 'c2',
      contactName: 'Alabok',
      contactAvatar: 'https://api.dicebear.com/7.x/identicon/svg?seed=Alabok',
      lastMessagePreview: 'You: Hello',
      lastMessageTimestamp: '9:40 AM',
      type: ConversationType.ai,
    ),
  ];

  static final Map<String, List<Message>> messages = {
    'c1': [
      Message(
        id: 'm1',
        sender: MessageSender.contact,
        timestamp: '16:44',
        type: MessageType.text,
        content: 'Hello, Jacob!',
      ),
      Message(
        id: 'm2',
        sender: MessageSender.user,
        timestamp: '16:48',
        type: MessageType.text,
        content: 'Hi Leslie',
      ),
      Message(
        id: 'm3',
        sender: MessageSender.contact,
        timestamp: '18:05',
        type: MessageType.giftCard,
        giftCardDetails: GiftCardDetails(
          senderName: 'Leslie Hawkins',
          item: 'Sunflower',
        ),
      ),
    ],
  };

  static final List<FollowingUser> following = [
    FollowingUser(
      id: 'f1',
      name: 'Laura Kim',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Laura',
    ),
    FollowingUser(
      id: 'f2',
      name: 'Marcus Gedik',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Marcus',
    ),
  ];

  static final List<FeedPost> feedPosts = [
    FeedPost(
      id: 'p1',
      authorName: 'Laura Kim',
      authorAvatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Laura',
      timestamp: '2 hours ago',
      content: 'Remembering a beautiful soul today.',
      imageUrl: 'https://picsum.photos/600/400?random=1',
      likesCount: 124,
      commentsCount: 18,
    ),
  ];

  static final List<Shop> shops = [
    Shop(
      id: 's1',
      name: 'Bloom with Grace',
      description: 'Short description about the shop',
      imageUrl: 'https://picsum.photos/600/300?random=flowers',
      products: [
        Product(
          id: 'p1',
          name: 'Product name',
          description: 'Short description for two lines',
          price: 100,
          imageUrl: 'https://picsum.photos/200/200?random=bouquet1',
          shopId: 's1',
        ),
      ],
    ),
    Shop(
      id: 's2',
      name: "Violy's Flower Shop",
      description: 'Short description about the shop',
      imageUrl: 'https://picsum.photos/600/300?random=flowers2',
      products: [
        Product(
          id: 'p2',
          name: 'Product name',
          description: 'Short description for two lines',
          price: 100,
          imageUrl: 'https://picsum.photos/200/200?random=bouquet2',
          shopId: 's2',
        ),
      ],
    ),
  ];
}
