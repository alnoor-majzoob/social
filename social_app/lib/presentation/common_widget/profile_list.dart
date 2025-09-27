import 'package:flutter/material.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/presentation/common_widget/profile_tile.dart';

class ProfileList extends StatelessWidget {
  final List<Profile> data;
  final ScrollController? controller;
  final void Function(BuildContext context, Profile profile, int index)?
      onTapProfile;

  const ProfileList({
    super.key,
    required this.data,
    this.controller,
    this.onTapProfile,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: controller,
      itemCount: data.length,
      itemBuilder: (context, index) {
        final profile = data[index];

        return ProfileTile(
          profile: profile,
          onTap: () {
            onTapProfile?.call(context, profile, index);
          },
        );
      },
    );
  }
}
