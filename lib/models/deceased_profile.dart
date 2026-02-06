class DeceasedProfileSummary {
  const DeceasedProfileSummary({
    required this.id,
    required this.name,
    required this.dateOfBirthOrPassing,
  });

  final String id;
  final String name;
  final String dateOfBirthOrPassing;
}

class DeceasedProfile {
  const DeceasedProfile({
    required this.id,
    required this.name,
    required this.dateOfBirth,
    required this.dateOfPassing,
    this.avatarUrl,
    this.bio,
    this.address,
    this.memorialDetails,
    this.intermentDetails,
    this.events = const [],
    this.highlights = const [],
    this.wallMessages = const [],
    this.followersCount = 0,
    this.followingCount = 0,
    this.postsCount = 0,
    this.donationsReceived,
    this.hasDonationFunctionality = false,
  });

  final String id;
  final String name;
  final String dateOfBirth;
  final String dateOfPassing;
  final String? avatarUrl;
  final String? bio;
  final String? address;
  final EventDetails? memorialDetails;
  final EventDetails? intermentDetails;
  final List<EventDetails> events;
  final List<Highlight> highlights;
  final List<WallMessage> wallMessages;
  final int followersCount;
  final int followingCount;
  final int postsCount;
  final DonationsReceived? donationsReceived;
  final bool hasDonationFunctionality;
}

class EventDetails {
  const EventDetails({
    required this.id,
    required this.title,
    required this.date,
    required this.placeName,
    required this.fullAddress,
    this.createdBy,
  });

  final String id;
  final String title;
  final String date;
  final String placeName;
  final String fullAddress;
  final String? createdBy;
}

class Highlight {
  const Highlight({
    required this.id,
    required this.imageUrl,
  });

  final String id;
  final String imageUrl;
}

class WallMessage {
  const WallMessage({
    required this.id,
    required this.content,
  });

  final String id;
  final String content;
}

class DonationsReceived {
  const DonationsReceived({
    required this.flowers,
    required this.candles,
    this.gifts = 0,
  });

  final int flowers;
  final int candles;
  final int gifts;
}
