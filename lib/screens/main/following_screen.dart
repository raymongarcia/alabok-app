import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

import '../../main.dart';
import '../../store/app_state.dart';
import '../../store/reducers.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Following',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: StoreConnector<AppState, AppState>(
        converter: (store) => store.state,
        builder: (context, state) {
          final store = StoreProvider.of<AppState>(context);
          return ListView.builder(
            itemCount: state.following.length,
            itemBuilder: (context, i) {
              final user = state.following[i];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage:
                      CachedNetworkImageProvider(user.avatarUrl),
                ),
                title: Text(user.name),
                trailing: TextButton(
                  onPressed: () =>
                      store.dispatch(ToggleFollowAction(user.id)),
                  child: Text(
                    user.isFollowing ? 'Following' : 'Follow',
                    style: TextStyle(
                      color: user.isFollowing
                          ? Colors.grey
                          : AppColors.primary,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
