import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';
import 'package:social_app/presentation/page/home/cubit/home_cubit.dart';
import 'package:social_app/presentation/page/home/widget/app_bottom_navigation.dart';
import 'package:animations/animations.dart';
import 'package:social_app/presentation/page/post/post_page.dart';
import 'package:social_app/presentation/page/profile/cubit/profile_cubit.dart';
import 'package:social_app/presentation/page/profile/profile_page.dart';
import 'package:social_app/presentation/page/search/cubit/search_cubit.dart';
import 'package:social_app/presentation/page/search/search_page.dart';
import 'package:social_app/service_locator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoggedOutState) {
            Navigator.pushReplacementNamed(context, '/auth');
          }
        },
        child: BlocBuilder<HomeCubit, int>(builder: (context, index) {
          return PageTransitionSwitcher(
            transitionBuilder: (
              Widget child,
              Animation<double> primaryAnimation,
              Animation<double> secondaryAnimation,
            ) {
              return SharedAxisTransition(
                animation: primaryAnimation,
                secondaryAnimation: secondaryAnimation,
                transitionType: SharedAxisTransitionType.horizontal,
                child: child,
              );
            },
            child: _buildCurrentPage(context, index),
          );
        }),
      ),
      bottomNavigationBar: const AppBottomNavigationBar(),
      floatingActionButton:
          BlocBuilder<HomeCubit, int>(builder: (context, index) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: index == 0
              ? FloatingActionButton(
                  onPressed: () => goToCreatePostPage(context),
                  child: const Icon(CupertinoIcons.add),
                )
              : null,
        );
      }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildCurrentPage(BuildContext context, int index) {
    if (index == 2) {
      final authCubit = context.read<AuthCubit>();
      final profileCubit = context.read<ProfileCubit>();

      profileCubit.fetchProfile(authCubit.currentUser!.id);
    }
    return pages[index];
  }

  static List<Widget> pages = [
    const PostPage(),
    BlocProvider(
      create: (context) => SearchCubit(serviceLocator()),
      child: const SearchPage(),
    ),
    const ProfilePage(),
  ];

  goToCreatePostPage(BuildContext context) async {
    await Navigator.pushNamed(context, '/create-post');
  }
}
