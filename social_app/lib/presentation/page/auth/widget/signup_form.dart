import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/util/pick_date.dart';
import 'package:social_app/core/util/show_snackbar.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';

import 'auth_birthday.dart';
import 'auth_button.dart';
import 'auth_text_action.dart';
import 'auth_text_field.dart';

class SignupForm extends StatefulWidget {
  final VoidCallback togglePages;

  const SignupForm({
    super.key,
    required this.togglePages,
  });

  @override
  State<SignupForm> createState() => _SigninFormState();
}

class _SigninFormState extends State<SignupForm> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  DateTime? birthday;

  void pickBirthday() async {
    final date = await pickDate(context, initialDate: birthday);

    if (date != null) {
      setState(() {
        birthday = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      margin: const EdgeInsets.all(25),
      width: size.width,
      height: size.height * 0.8,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          AuthTextField(
            controller: firstNameController,
            hintText: 'First name',
          ),
          const SizedBox(
            height: 15,
          ),
          AuthTextField(
            controller: lastNameController,
            hintText: 'Last name',
          ),
          const SizedBox(
            height: 15,
          ),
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
          AuthBirthday(
            onTap: pickBirthday,
            birthday: birthday,
          ),
          const SizedBox(
            height: 25,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: AuthButton(
              text: 'Sigup',
              onPressed: signup,
            ),
          ),
          const Spacer(),
          AuthTextAction(
            actionText: 'Sign in',
            explainText: 'Already have an account? ',
            onActionPressed: widget.togglePages,
          ),
        ],
      ),
    );
  }

  void signup() {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        birthday == null) {
      showSnackbar(context, 'Please fill all fields');
    } else {
      context.read<AuthCubit>().signup(
            firstName: firstNameController.text,
            lastName: lastNameController.text,
            email: emailController.text,
            password: passwordController.text,
            birthday: birthday!,
          );
    }
  }
}
