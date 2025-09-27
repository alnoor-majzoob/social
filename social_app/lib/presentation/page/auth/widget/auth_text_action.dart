// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class AuthTextAction extends StatelessWidget {
  final String? explainText;
  final String actionText;
  final VoidCallback onActionPressed;

  const AuthTextAction({
    Key? key,
    this.explainText,
    required this.actionText,
    required this.onActionPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (explainText != null)
          Text(
            explainText!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.background,
                ),
          ),
        TextButton(
          onPressed: onActionPressed,
          child: Text(
            actionText,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.background,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ],
    );
  }
}
