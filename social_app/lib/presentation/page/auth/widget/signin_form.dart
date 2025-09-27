import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/util/show_snackbar.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';

import 'auth_button.dart';
import 'auth_text_action.dart';
import 'auth_text_field.dart';

class SigninForm extends StatefulWidget {
  final VoidCallback togglePages;

  const SigninForm({
    super.key,
    required this.togglePages,
  });

  @override
  State<SigninForm> createState() => _SigninFormState();
}

class _SigninFormState extends State<SigninForm> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      margin: const EdgeInsets.all(25),
      width: size.width,
      height: size.height * 0.6,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          AuthTextField(
            controller: emailController,
            hintText: 'Email',
          ),
          const SizedBox(
            height: 15,
          ),
          AuthTextField(
            controller: passwordController,
            hintText: 'Password',
            isObscured: true,
          ),
          const SizedBox(
            height: 25,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: AuthButton(
              text: 'Sigin',
              onPressed: signin,
            ),
          ),
          const Spacer(),
          AuthTextAction(
            actionText: 'Sign up',
            explainText: 'Don\'t have an account? ',
            onActionPressed: widget.togglePages,
          ),
        ],
      ),
    );
  }

  void signin() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showSnackbar(context, 'Please fill all fields');
    } else {
      context.read<AuthCubit>().login(
            email: emailController.text,
            password: passwordController.text,
          );
    }
  }
}
