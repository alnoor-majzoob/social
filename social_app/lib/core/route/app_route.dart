import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/presentation/page/auth/auth_page.dart';
import 'package:social_app/presentation/page/home/home_page.dart';
import 'package:social_app/presentation/page/post/create_post_page.dart';
import 'package:social_app/presentation/page/post/cubit/comment_cubit.dart';
import 'package:social_app/presentation/page/post/post_view_page.dart';
import 'package:social_app/presentation/page/profile/cubit/follow_cubit.dart';
import 'package:social_app/presentation/page/profile/cubit/profile_cubit.dart';
import 'package:social_app/presentation/page/profile/edit_profile_page.dart';
import 'package:social_app/presentation/page/profile/followers_page.dart';
import 'package:social_app/presentation/page/profile/profile_page.dart';
import 'package:social_app/presentation/page/settings/setting_page.dart';
import 'package:social_app/service_locator.dart';

Route<dynamic>? appRoutes(RouteSettings settings) {
  final name = settings.name;

  switch (name) {
    case '/home':
      return MaterialPageRoute(
        builder: (context) => const HomePage(),
      );
    case '/auth':
      return MaterialPageRoute(
        builder: (context) => const AuthPage(),
      );
    case '/profile':
      {
        final profile = settings.arguments as Profile;

        return MaterialPageRoute<Profile>(
          builder: (context) => BlocProvider(
            create: (context) =>
                ProfileCubit(serviceLocator())..setProfile(profile),
            child: const ProfilePage(),
          ),
        );
      }
    case '/edit-profile':
      {
        return MaterialPageRoute<Profile>(
          builder: (context) => const EditProfilePage(),
        );
      }
    case '/view-followers':
      {
        final id = settings.arguments.toString();
        return MaterialPageRoute<Profile>(
          builder: (context) => BlocProvider<FollowersCubit>(
            create: (context) => FollowersCubit(serviceLocator(), id),
            child: const FollowViewPage(
              forFollowers: true,
            ),
          ),
        );
      }
    case '/view-following':
      {
        final id = settings.arguments.toString();

        return MaterialPageRoute<Profile>(
          builder: (context) => BlocProvider(
            create: (context) => FollowingCubit(serviceLocator(), id),
            child: const FollowViewPage(
              forFollowers: false,
            ),
          ),
        );
      }
    case '/create-post':
      {
        return MaterialPageRoute<Profile>(
          builder: (context) => const CreatePostPage(),
        );
      }
    case '/settings':
      {
        return MaterialPageRoute<Profile>(
          builder: (context) => const SettingPage(),
        );
      }
    case '/post-view':
      {
        final args = settings.arguments as Map;
        final postIndex = args['index'];
        final postId = args['postId'];

        return MaterialPageRoute<Profile>(
          builder: (context) => BlocProvider(
            create: (context) =>
                CommentCubit(serviceLocator())..fetchPostComments(postId),
            child: PostViewPage(
              index: postIndex,
            ),
          ),
        );
      }

    default:
      return MaterialPageRoute(
        builder: (context) => const AuthPage(),
      );
  }
}
