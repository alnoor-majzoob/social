import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/presentation/common_widget/loader.dart';
import 'package:social_app/presentation/common_widget/profile_list.dart';
import 'package:social_app/presentation/page/search/cubit/search_cubit.dart';
import 'package:social_app/presentation/page/search/widget/search_widget.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final profileListController = ScrollController();

  @override
  void initState() {
    profileListController.addListener(() {
      if (profileListController.position.pixels >=
          profileListController.position.maxScrollExtent) {
        context.read<SearchCubit>().goToNextPage();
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
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: SearchWidget(
                onChanged: context.read<SearchCubit>().search,
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: BlocConsumer<SearchCubit, SearchState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is SearchLoadingState && state.lastResult == null) {
                    return const Loader();
                  } else if (state is SearchLoadingState) {
                    return Stack(
                      children: [
                        Positioned.fill(
                          child: _buildProfileList(state.lastResult!),
                        ),
                        const Positioned(
                          left: 0,
                          right: 0,
                          bottom: 25,
                          child: Loader(),
                        ),
                      ],
                    );
                  } else if (state is SearchResultState) {
                    return _buildProfileList(state.result);
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileList(PageData<Profile> data) => data.items.isEmpty
      ? data.currentPage == -1
          ? const SizedBox()
          : Center(
              child: Text(
                'There is no result.',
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
                    .read<SearchCubit>()
                    .invilidateChanges(result, index),
              );
            }
          },
        );
}
