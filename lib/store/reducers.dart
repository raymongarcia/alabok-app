import '../models/feed_post.dart';
import '../models/message.dart';
import 'app_state.dart';

AppState appReducer(AppState state, dynamic action) {
  return AppState(
    currentUser: state.currentUser,
    userProfile: state.userProfile,
    deceasedProfiles: state.deceasedProfiles,
    following: _followingReducer(state.following, action),
    posts: state.posts,
    conversations: state.conversations,
    messages: _messagesReducer(state.messages, action),
    cartItems: state.cartItems,
    cartSelectedIds: _cartSelectedReducer(state.cartSelectedIds, action),
  );
}

List<FollowingUser> _followingReducer(
  List<FollowingUser> following, dynamic action,
) {
  if (action is ToggleFollowAction) {
    return following
        .map(
          (u) => u.id == action.userId
              ? u.copyWith(isFollowing: !u.isFollowing)
              : u,
        )
        .toList();
  }
  return following;
}

List<Message> _messagesReducer(List<Message> messages, dynamic action) {
  if (action is SetMessagesAction) {
    return action.messages;
  }
  return messages;
}

Map<String, bool> _cartSelectedReducer(
  Map<String, bool> selected, dynamic action,
) {
  if (action is ToggleCartSelectAction) {
    return {...selected, action.productId: !(selected[action.productId] ?? true)};
  }
  return selected;
}

class ToggleFollowAction {
  ToggleFollowAction(this.userId);
  final String userId;
}

class SetMessagesAction {
  SetMessagesAction(this.messages);
  final List<Message> messages;
}

class ToggleCartSelectAction {
  ToggleCartSelectAction(this.productId);
  final String productId;
}
