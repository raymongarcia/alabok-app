import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

import '../../data/mock_data.dart';
import '../../main.dart';
import '../../models/deceased_profile.dart';
import '../../store/app_state.dart';

class DeceasedProfileScreen extends StatefulWidget {
  const DeceasedProfileScreen({super.key, required this.profileId});

  final String profileId;

  @override
  State<DeceasedProfileScreen> createState() => _DeceasedProfileScreenState();
}

class _DeceasedProfileScreenState extends State<DeceasedProfileScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, DeceasedProfile?>(
      converter: (store) {
        return store.state.deceasedProfiles[widget.profileId] ??
            MockData.deceasedProfile;
      },
      builder: (context, profile) {
        if (profile == null) {
          return const Scaffold(
            body: Center(child: Text('Profile not found')),
          );
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text(
              'Profile',
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  color: AppColors.primaryLight,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundImage: profile.avatarUrl != null
                            ? CachedNetworkImageProvider(profile.avatarUrl!)
                            : null,
                        child: profile.avatarUrl == null
                            ? const Icon(Icons.person, size: 48)
                            : null,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        profile.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (profile.bio != null)
                        Text(
                          profile.bio!,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          OutlinedButton(
                            onPressed: () {},
                            child: const Text('Share profile'),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black87,
                            ),
                            child: const Text('Follow'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${profile.followersCount} Followers  '
                        '${profile.followingCount} Following  '
                        '${profile.postsCount} Posts',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      if (profile.hasDonationFunctionality &&
                          profile.donationsReceived != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Send a donation',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(Icons.local_florist),
                                      label: const Text('Flowers'),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () {},
                                      icon: const Icon(Icons.wb_sunny_outlined),
                                      label: const Text('Candles'),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Donations received',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '🌸 ${profile.donationsReceived!.flowers} Flowers  '
                                '🕯️ ${profile.donationsReceived!.candles} Candles',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Row(
                  children: [
                    _TabButton(
                      label: 'About',
                      isSelected: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                    _TabButton(
                      label: 'Highlights',
                      isSelected: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                    _TabButton(
                      label: 'Events',
                      isSelected: _selectedTab == 2,
                      onTap: () => setState(() => _selectedTab = 2),
                    ),
                    _TabButton(
                      label: 'Wall',
                      isSelected: _selectedTab == 3,
                      onTap: () => setState(() => _selectedTab = 3),
                    ),
                  ],
                ),
                if (_selectedTab == 0) _AboutTab(profile: profile),
                if (_selectedTab == 1) _HighlightsTab(profile: profile),
                if (_selectedTab == 2) _EventsTab(profile: profile),
                if (_selectedTab == 3) _WallTab(profile: profile),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: isSelected ? AppColors.primary : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab({required this.profile});

  final DeceasedProfile profile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Date of birth: ${profile.dateOfBirth}'),
          Text('Date of death: ${profile.dateOfPassing}'),
          if (profile.memorialDetails != null) ...[
            const SizedBox(height: 16),
            Text(
              profile.memorialDetails!.title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            Text('Date: ${profile.memorialDetails!.date}'),
            Text('Place: ${profile.memorialDetails!.placeName}'),
          ],
          if (profile.intermentDetails != null) ...[
            const SizedBox(height: 16),
            Text(
              profile.intermentDetails!.title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            Text('Date: ${profile.intermentDetails!.date}'),
          ],
        ],
      ),
    );
  }
}

class _HighlightsTab extends StatelessWidget {
  const _HighlightsTab({required this.profile});

  final DeceasedProfile profile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 1,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: profile.highlights.length,
        itemBuilder: (context, i) {
          return Image.network(
            profile.highlights[i].imageUrl,
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}

class _EventsTab extends StatelessWidget {
  const _EventsTab({required this.profile});

  final DeceasedProfile profile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: profile.events
            .map(
              (e) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text('Date: ${e.date}'),
                    Text('Place: ${e.placeName}'),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _WallTab extends StatelessWidget {
  const _WallTab({required this.profile});

  final DeceasedProfile profile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${profile.name}'s wall",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                ),
                child: const Text('+ Add'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...profile.wallMessages.map(
            (msg) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(msg.content),
            ),
          ),
        ],
      ),
    );
  }
}
