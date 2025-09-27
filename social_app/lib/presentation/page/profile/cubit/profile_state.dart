part of 'profile_cubit.dart';

abstract class ProfileState {}

final class ProfileInitialState extends ProfileState {}

final class ProfileLoadingState extends ProfileState {}

final class ProfileLoadedState extends ProfileState {
  final Profile profile;

  ProfileLoadedState(this.profile);
}

final class ProfileErrorState extends ProfileState {
  final String error;

  ProfileErrorState(this.error);
}
