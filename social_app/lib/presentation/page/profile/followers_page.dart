import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/presentation/common_widget/loader.dart';
import 'package:social_app/presentation/common_widget/profile_list.dart';
import 'package:social_app/presentation/page/profile/cubit/follow_cubit.dart';

class FollowViewPage extends StatefulWidget {
  final bool forFollowers;

  const FollowViewPage({super.key, required this.forFollowers});

  @override
  State<FollowViewPage> createState() => _FollowPageState();
}

class _FollowPageState extends State<FollowViewPage> {
  final profileListController = ScrollController();

  @override
  void initState() {
    profileListController.addListener(() {
      if (profileListController.position.pixels >=
          profileListController.position.maxScrollExtent) {
        if (widget.forFollowers) {
          context.read<FollowersCubit>().goToNextPage();
        } else {
          context.read<FollowingCubit>().goToNextPage();
        }
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    profileListController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.forFollowers ? 'Followers' : 'Following'),
        backgroundColor: Colors.transparent,
      ),
      body: widget.forFollowers ? _followersBuilder() : _followingBuilder(),
    );
  }

  Widget _followingBuilder() {
    return BlocBuilder<FollowingCubit, FollowBaseState>(
      builder: (context, state) {
        if (state is FollowLoadingState && state.profiles == null) {
          return const Loader();
        } else if (state is FollowLoadingState) {
          return Stack(
            children: [
              Positioned.fill(
                child: _buildProfileList(state.profiles!),
              ),
              const Positioned(left: 0, right: 0, bottom: 25, child: Loader()),
            ],
          );
        } else if (state is FollowLoadedState) {
          return _buildProfileList(state.profilesPage);
        } else {
          return const SizedBox();
        }
      },
    );
  }

  Widget _followersBuilder() {
    return BlocBuilder<FollowersCubit, FollowBaseState>(
      builder: (context, state) {
        if (state is FollowLoadingState && state.profiles == null) {
          return const Loader();
        } else if (state is FollowLoadingState) {
          return Stack(
            children: [
              Positioned.fill(
                child: _buildProfileList(state.profiles!),
              ),
              const Positioned(left: 0, right: 0, bottom: 25, child: Loader()),
            ],
          );
        } else if (state is FollowLoadedState) {
          return _buildProfileList(state.profilesPage);
        } else {
          return const SizedBox();
        }
      },
    );
  }

  Widget _buildProfileList(PageData<Profile> data) => data.items.isEmpty
      ? data.currentPage == -1
          ? const SizedBox()
          : Center(
              child: Text(
                'There is no users.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            )
      : ProfileList(
          controller: profileListController,
          data: data.items,
          onTapProfile: (context, profile, index) async {
            final result = await Navigator.of(context)
                .pushNamed<Profile>('/profile', arguments: profile);

            if (result != null && result != profile) {
              Future.sync(
                () => context
                    .read<FollowBaseCubit>()
                    .invilidateChanges(result, index),
              );
            }
          },
        );
}
