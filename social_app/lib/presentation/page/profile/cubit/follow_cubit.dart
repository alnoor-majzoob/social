import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/domain/repository/profile_repository.dart';

part 'follow_state.dart';

typedef PageLoader = Future<Either<PageData<Profile>, String>> Function(
    PageData<Profile>? prevPage);

class FollowBaseCubit extends Cubit<FollowBaseState> {
  final ProfileRepository profileRepository;
  final PageLoader loader;

  FollowBaseCubit(this.profileRepository, {required this.loader})
      : super(FollowInitialState());

  void fetch(String profileId) async {
    emit(FollowLoadingState());
    final result = await loader(null);

    result.fold(
      (profile) {
        emit(FollowLoadedState(profile, profileId));
      },
      (error) {
        emit(FollowErrorState(error));
      },
    );
  }

  void goToNextPage() async {
    if (state is! FollowLoadedState) {
      return;
    }

    final prevState = (state as FollowLoadedState);
    final prevPageData = prevState.profilesPage;

    if (prevPageData.nextPage == null) {
      return;
    }

    emit(FollowLoadingState(prevPageData));
    final newPage = await loader(prevPageData);
    newPage.fold(
      (pageData) {
        emit(
          FollowLoadedState(
            pageData.copyWith(
              items: [...prevPageData.items, ...pageData.items],
            ),
            prevState.profileId,
          ),
        );
      },
      (error) {
        emit(FollowErrorState(error));
        emit(FollowLoadedState(prevPageData, prevState.profileId));
      },
    );
  }

  invilidateChanges(Profile profile, int index) {
    if (state is! FollowLoadedState) {
      return;
    }

    final currentState = (state as FollowLoadedState);
    final currentPageData = currentState.profilesPage;

    emit(
      FollowLoadedState(
        currentPageData.copyWith(
          items: currentPageData.items..[index] = profile,
        ),
        currentState.profileId,
      ),
    );
  }
}

class FollowersCubit extends FollowBaseCubit {
  final String profileId;

  FollowersCubit(super.profileRepository, this.profileId)
      : super(
          loader: (data) async {
            return await profileRepository.viewProfileFollowers(
              profileId,
              page: data?.nextPage ?? 0,
              limit: 15,
            );
          },
        ) {
    fetch(profileId);
  }
}

class FollowingCubit extends FollowBaseCubit {
  final String profileId;

  FollowingCubit(super.profileRepository, this.profileId)
      : super(
          loader: (data) async {
            return await profileRepository.viewProfileFollowings(
              profileId,
              page: data?.nextPage ?? 0,
              limit: 15,
            );
          },
        ) {
    fetch(profileId);
  }
}
