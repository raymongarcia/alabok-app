class FeedPost {
  const FeedPost({
    required this.id,
    required this.authorName,
    required this.authorAvatar,
    required this.timestamp,
    this.content,
    this.imageUrl,
    required this.likesCount,
    required this.commentsCount,
  });

  final String id;
  final String authorName;
  final String authorAvatar;
  final String timestamp;
  final String? content;
  final String? imageUrl;
  final int likesCount;
  final int commentsCount;
}

class FollowingUser {
  const FollowingUser({
    required this.id,
    required this.name,
    required this.avatarUrl,
    this.isFollowing = true,
  });

  final String id;
  final String name;
  final String avatarUrl;
  final bool isFollowing;

  FollowingUser copyWith({bool? isFollowing}) =>
      FollowingUser(
        id: id,
        name: name,
        avatarUrl: avatarUrl,
        isFollowing: isFollowing ?? this.isFollowing,
      );
}
