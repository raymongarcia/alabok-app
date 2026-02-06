enum UserType { family, serviceProvider }

class User {
  const User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.type = UserType.family,
  });

  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final UserType type;

  String get firstName => name.split(' ').firstOrNull ?? name;

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    UserType? type,
  }) =>
      User(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        type: type ?? this.type,
      );
}
