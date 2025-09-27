part of 'follow_cubit.dart';

abstract class FollowBaseState {}

class FollowInitialState extends FollowBaseState {}

class FollowLoadingState extends FollowBaseState {
  final PageData<Profile>? profiles;

  FollowLoadingState([this.profiles]);
}

class FollowLoadedState extends FollowBaseState {
  final String? profileId;
  final PageData<Profile> profilesPage;

  FollowLoadedState(this.profilesPage, [this.profileId]);
}

class FollowErrorState extends FollowBaseState {
  final String error;

  FollowErrorState(this.error);
}
