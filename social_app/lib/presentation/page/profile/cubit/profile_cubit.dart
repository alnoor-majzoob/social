import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/domain/repository/profile_repository.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository repository;

  ProfileCubit(this.repository) : super(ProfileInitialState());

  void fetchProfile(String id) async {
    emit(ProfileLoadingState());
    final result = await repository.fetchProfile(id);
    result.fold(
      (profile) {
        emit(ProfileLoadedState(profile));
      },
      (error) {
        emit(ProfileErrorState(error));
      },
    );
  }

  void setProfile(Profile profile) {
    emit(ProfileLoadedState(profile));
  }

  void toggleFollowState() {
    final profile = (state as ProfileLoadedState).profile;

    final lastState = profile.isFollowedByMe;

    emit(
      ProfileLoadedState(
        profile.copyWith(
          isFollowedByMe: !lastState,
          followers: lastState ? profile.followers - 1 : profile.followers + 1,
        ),
      ),
    );
    repository.toggleFollowState(profile.id).catchError((error) {
      emit(ProfileLoadedState(profile));
      return error;
    });
  }

  void updateProfile({String? bio, String? imagePath}) async {
    final oldProfile = (state as ProfileLoadedState).profile;

    emit(ProfileLoadingState());
    final result = await repository.updateProfile(
      bio: bio,
      imagePath: imagePath,
    );

    result.fold(
      (profile) {
        emit(ProfileLoadedState(profile));
      },
      (error) {
        emit(ProfileLoadedState(oldProfile));
      },
    );
  }
}
