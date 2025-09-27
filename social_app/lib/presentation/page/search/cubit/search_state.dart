part of 'search_cubit.dart';

abstract class SearchState {}

final class SearchInitialState extends SearchState {}

final class SearchLoadingState extends SearchState {
  final String? q;
  final PageData<Profile>? lastResult;

  SearchLoadingState([this.q, this.lastResult]);
}

final class SearchResultState extends SearchState {
  final String q;
  final PageData<Profile> result;

  SearchResultState(this.q, this.result);
}

final class SearchErrorState extends SearchState {
  final String error;

  SearchErrorState(this.error);
}
