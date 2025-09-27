import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';
import 'package:social_app/presentation/page/settings/cubit/theme_cubit.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Column(
        children: [
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
            onTap: () => toggleMode(context),
            title: const Text('Dark mode'),
            trailing: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, state) {
                return CupertinoSwitch(
                    value: state == ThemeMode.dark ? true : false,
                    onChanged: (_) => toggleMode(context));
              },
            ),
          ),
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
            onTap: context.read<AuthCubit>().logout,
            title: const Text('Logout'),
            trailing: const Icon(Icons.logout_rounded),
          )
        ],
      ),
    );
  }

  toggleMode(BuildContext context) {
    context.read<ThemeCubit>().toggleThemeMode();
  }
}
