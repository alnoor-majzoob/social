// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const AuthButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Padding(
          padding: const EdgeInsets.only(left: 6),
          child: Icon(Icons.arrow_right_alt_rounded,
              color: Theme.of(context).colorScheme.onSurface),
        ),
        label: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
