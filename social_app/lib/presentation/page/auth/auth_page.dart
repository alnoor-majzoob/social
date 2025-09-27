import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/util/show_snackbar.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';

import 'widget/signin_form.dart';
import 'widget/signup_form.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageBodyState();
}

class _AuthPageBodyState extends State<AuthPage> {
  late bool isShowSignin = true;

  void toggleForms() {
    setState(() {
      isShowSignin = !isShowSignin;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthErrorState) {
                showSnackbar(context, state.error);
              }

              if (state is AuthLoggedInState) {
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            child: const SizedBox(),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            height: isShowSignin ? size.height * 0.5 : size.height * 0.7,
            bottom: 0,
            width: size.width,
            child: Container(
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(25)),
                color: Theme.of(context).colorScheme.primary,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    spreadRadius: -1,
                    offset: Offset(-4, -4),
                  ),
                ],
              ),
              child: AnimatedCrossFade(
                firstChild: SigninForm(
                  togglePages: toggleForms,
                ),
                secondChild: SignupForm(
                  togglePages: toggleForms,
                ),
                crossFadeState: isShowSignin
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                duration: const Duration(milliseconds: 200),
              ),
            ),
          ),
          Positioned(
            bottom: size.height * 0.5,
            width: size.width,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: isShowSignin ? 1 : 0,
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Text(
                  'Sign In',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: size.height * 0.7,
            width: size.width,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: !isShowSignin ? 1 : 0,
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Text(
                  'Create\nan account',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            top: 0,
            left: isShowSignin ? -100 : 0,
            child: SafeArea(
              child: FadeInDownBig(
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: IconButton(
                    onPressed: toggleForms,
                    icon: const Icon(
                      Icons.arrow_back_ios_rounded,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child:
                  BlocBuilder<AuthCubit, AuthState>(builder: (context, state) {
                return AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: state is AuthLoadingState ? 1 : 0,
                  child: Container(
                    color: Theme.of(context).colorScheme.surface,
                    child: const Center(
                      child: CircularProgressIndicator.adaptive(),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
