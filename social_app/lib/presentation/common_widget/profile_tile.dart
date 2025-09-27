import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';
import 'package:social_app/presentation/page/profile/widget/profile_image.dart';

class ProfileTile extends StatelessWidget {
  final Profile profile;
  final VoidCallback? onTap;

  const ProfileTile({
    super.key,
    required this.profile,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAppUserProfile =
        context.read<AuthCubit>().currentUser?.id == profile.id;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 10),
      leading: ProfileImage(
        url: profile.image,
        iconSize: 30,
      ),
      title: Text(
        '${profile.fullName}${isAppUserProfile ? ' (You)' : ''}',
      ),
      onTap: onTap,
    );
  }
}
