import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/domain/repository/profile_repository.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final ProfileRepository profileRepository;

  SearchCubit(this.profileRepository) : super(SearchInitialState());

  void search(String q) async {
    if (q.trim().isEmpty) {
      emit(SearchResultState(q, PageData.empty()));
      return;
    }
    emit(SearchLoadingState());
    final result = await profileRepository.searchProfile(q, page: 0, limit: 10);
    result.fold(
      (pageData) {
        emit(SearchResultState(q, pageData));
      },
      (error) {
        emit(SearchErrorState(error));
      },
    );
  }

  void goToNextPage() async {
    if (state is! SearchResultState) {
      return;
    }

    final prevState = (state as SearchResultState);
    final prevPageData = prevState.result;

    if (prevPageData.nextPage == null) {
      return;
    }

    emit(SearchLoadingState(prevState.q, prevPageData));
    final newPage = await profileRepository.searchProfile(prevState.q,
        page: prevPageData.nextPage!, limit: prevPageData.limit);
    newPage.fold(
      (pageData) {
        emit(
          SearchResultState(
            prevState.q,
            pageData.copyWith(
              items: [...prevPageData.items, ...pageData.items],
            ),
          ),
        );
      },
      (error) {
        emit(SearchErrorState(error));
        emit(SearchResultState(prevState.q, prevPageData));
      },
    );
  }

  void invilidateChanges(Profile profile, int index) {
    if (state is! SearchResultState) {
      return;
    }

    final currentState = (state as SearchResultState);
    final currentPageData = currentState.result;

    emit(
      SearchResultState(
        currentState.q,
        currentPageData.copyWith(
          items: currentPageData.items..[index] = profile,
        ),
      ),
    );
  }
}
