import '../data/mock_data.dart';
import '../models/conversation.dart';
import '../models/deceased_profile.dart';
import '../models/feed_post.dart';
import '../models/message.dart';
import '../models/product.dart';
import '../models/user.dart';

class AppState {
  const AppState({
    this.currentUser,
    this.userProfile,
    this.deceasedProfiles = const {},
    this.following = const [],
    this.posts = const [],
    this.conversations = const [],
    this.messages = const [],
    this.cartItems = const [],
    this.cartSelectedIds = const {},
  });

  final User? currentUser;
  final UserProfile? userProfile;
  final Map<String, DeceasedProfile> deceasedProfiles;
  final List<FollowingUser> following;
  final List<FeedPost> posts;
  final List<Conversation> conversations;
  final List<Message> messages;
  final List<CartItem> cartItems;
  final Map<String, bool> cartSelectedIds;

  factory AppState.initial() => AppState(
        currentUser: MockData.currentUser,
        userProfile: UserProfile(
          user: MockData.currentUser,
          deceasedLovedOnes: MockData.deceasedLovedOnes,
        ),
        deceasedProfiles: {'d1': MockData.deceasedProfile},
        following: MockData.following,
        posts: MockData.feedPosts,
        conversations: MockData.conversations,
        cartItems: [
          CartItem(
            product: MockData.shops[0].products[0],
            quantity: 2,
            shopId: MockData.shops[0].id,
            shopName: MockData.shops[0].name,
          ),
          CartItem(
            product: MockData.shops[1].products[0],
            quantity: 1,
            shopId: MockData.shops[1].id,
            shopName: MockData.shops[1].name,
          ),
        ],
        cartSelectedIds: {'p1': true, 'p2': false},
      );
}

class UserProfile {
  const UserProfile({
    required this.user,
    required this.deceasedLovedOnes,
  });

  final User user;
  final List<DeceasedProfileSummary> deceasedLovedOnes;
}
