import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/route/app_route.dart';
import 'package:social_app/core/theme/dark_mode.dart';
import 'package:social_app/core/theme/light_mode.dart';
import 'package:social_app/presentation/common_widget/loader.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';
import 'package:social_app/presentation/page/home/cubit/home_cubit.dart';
import 'package:social_app/presentation/page/post/cubit/post_cubit.dart';
import 'package:social_app/presentation/page/profile/cubit/profile_cubit.dart';
import 'package:social_app/presentation/page/settings/cubit/theme_cubit.dart';
import 'package:social_app/service_locator.dart';

class SocialApp extends StatelessWidget {
  const SocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
      ),
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => serviceLocator()..checkAuthStatus(),
        ),
        BlocProvider<HomeCubit>(
          create: (context) => HomeCubit(),
        ),
        BlocProvider<ProfileCubit>(
          create: (context) => ProfileCubit(
            serviceLocator(),
          ),
        ),
        BlocProvider<PostCubit>(
          create: (context) =>
              PostCubit(serviceLocator())..fetchTimelinePosts(),
        ),
        BlocProvider<ThemeCubit>(
          create: (context) => ThemeCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateRoute: appRoutes,
            theme: lightMode,
            darkTheme: darkMode,
            // themeMode: mode,
            locale: DevicePreview.locale(context),
            builder: DevicePreview.appBuilder,
            themeAnimationStyle: AnimationStyle(),
            themeAnimationCurve: Curves.linear,
            themeAnimationDuration: const Duration(milliseconds: 400),
            home: Scaffold(
              body: BlocListener<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthLoggedInState) {
                    Navigator.pushReplacementNamed(context, '/home');
                  }

                  if (state is AuthLoggedOutState) {
                    Navigator.pushReplacementNamed(context, '/auth');
                  }
                },
                child: const Loader(),
              ),
            ),
          );
        },
      ),
    );
  }
}
