import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:social_app/domain/entity/post.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/presentation/common_widget/loader.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';
import 'package:social_app/presentation/page/post/cubit/post_cubit.dart';
import 'package:social_app/presentation/page/profile/cubit/profile_cubit.dart';
import 'package:social_app/presentation/page/profile/widget/bio_view.dart';
import 'package:social_app/presentation/page/profile/widget/follow_button.dart';
import 'package:social_app/presentation/page/profile/widget/profile_birthday.dart';
import 'package:social_app/presentation/page/profile/widget/profile_counter.dart';
import 'package:social_app/presentation/page/profile/widget/profile_image.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoadedState) {
              final isAppUserProfile =
                  state.profile.id == context.read<AuthCubit>().currentUser?.id;

              return Column(
                children: [
                  AppBar(
                    leading: !isAppUserProfile
                        ? IconButton(
                            onPressed: () => navigateBack(context),
                            icon: const Icon(Icons.arrow_back_ios_rounded))
                        : IconButton(
                            onPressed: () => navigateToSettings(context),
                            icon: const Icon(Icons.settings)),
                    actions: isAppUserProfile
                        ? [
                            Hero(
                              tag: 'save',
                              child: Material(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerLow,
                                shape: const CircleBorder(),
                                child: IconButton(
                                  padding: const EdgeInsets.all(15),
                                  onPressed: () => editProfile(context),
                                  icon: const Icon(CupertinoIcons.pencil),
                                ),
                              ),
                            ),
                          ]
                        : null,
                    scrolledUnderElevation: 0,
                    elevation: 0,
                    backgroundColor: Colors.transparent,
                  ),
                  Expanded(
                      child: _buildPageBody(
                          context, state.profile, isAppUserProfile)),
                ],
              );
            } else if (state is ProfileErrorState) {
              return Center(
                child: Text(
                  state.error,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              );
            } else {
              return const Loader();
            }
          },
        ),
      ),
    );
  }

  Widget _buildPageBody(
          BuildContext context, Profile profile, bool isAppUserProfile) =>
      SingleChildScrollView(
        child: Column(
          children: [
            Center(
                child: Hero(
                    tag: 'avatar', child: ProfileImage(url: profile.image))),
            const SizedBox(
              height: 15,
            ),
            Text(
              '${profile.firstName} ${profile.lastName}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(
              height: 15,
            ),
            ProfileCounter(
              profile: profile,
              onViewFollowers: () => viewProfileFollowers(context, profile),
              onViewFollowing: () => viewPorfileFollowing(context, profile),
            ),
            const SizedBox(
              height: 15,
            ),
            ProfileBirthday(birthday: profile.birthday),
            if (!isAppUserProfile)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 15,
                  ),
                  FollowButton(
                    onPressed: () => toggleFollowState(context),
                    status: profile.isFollowedByMe,
                  ),
                ],
              ),
            const SizedBox(
              height: 15,
            ),
            BioView(
              text: profile.bio,
            ),
            const SizedBox(
              height: 15,
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Posts',
              ),
            ),
            BlocBuilder<PostCubit, PostState>(
              builder: (context, state) {
                if (state is PostLoadingState) {
                  return const Loader();
                } else if (state is PostLoadedState) {
                  if (state.postsPage.items.isEmpty) {
                    return const Center(
                      child: Text('There is no posts'),
                    );
                  } else {
                    return GridView.builder(
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 5,
                        mainAxisSpacing: 5,
                        childAspectRatio: 1 / 1.5,
                      ),
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.postsPage.items.length,
                      itemBuilder: (context, index) {
                        final post = state.postsPage.items[index];

                        return _buildPostImage(context, index, post);
                      },
                    );
                  }
                } else if (state is PostErrorState) {
                  return Center(
                    child: Text(state.error),
                  );
                }

                return const SizedBox();
              },
            ),
          ],
        ),
      );

  GestureDetector _buildPostImage(BuildContext context, int index, Post post) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/post-view',
          arguments: {
            'index': index,
            'postId': post.id,
          },
        );
      },
      child: Image(
        image: NetworkImage(post.image),
        fit: BoxFit.cover,
        loadingBuilder: (context, child, chunk) {
          if (chunk == null) {
            return child;
          }

          return Shimmer(
            duration: const Duration(seconds: 1),
            child: const SizedBox(),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            CupertinoIcons.person_fill,
            size: 35,
            color: Theme.of(context).colorScheme.surfaceTint,
          );
        },
      ),
    );
  }

  toggleFollowState(BuildContext context) =>
      context.read<ProfileCubit>().toggleFollowState();

  navigateBack(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final profile = cubit.state is ProfileLoadedState
        ? (cubit.state as ProfileLoadedState).profile
        : null;
    Navigator.pop(context, profile);
  }

  editProfile(BuildContext context) {
    Navigator.pushNamed(context, '/edit-profile');
  }

  viewProfileFollowers(BuildContext context, Profile profile) {
    Navigator.pushNamed(context, '/view-followers', arguments: profile.id);
  }

  viewPorfileFollowing(BuildContext context, Profile profile) {
    Navigator.pushNamed(context, '/view-following', arguments: profile.id);
  }

  navigateToSettings(BuildContext context) {
    Navigator.pushNamed(context, '/settings');
  }
}
