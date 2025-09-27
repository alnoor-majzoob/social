import 'package:flutter/material.dart';
import 'package:social_app/core/util/formatter/format_birthday_date.dart';

class AuthBirthday extends StatelessWidget {
  final DateTime? birthday;
  final VoidCallback onTap;

  const AuthBirthday({
    super.key,
    this.birthday,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryFixedDim,
              borderRadius: BorderRadius.circular(15),
            ),
            child: birthday == null
                ? Text(
                    'Select birthday',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimaryFixed,
                        ),
                  )
                : Text(
                    formatBirthdayDate(birthday!),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimaryFixed,
                        ),
                  ),
          ),
        ),
      ),
    );
  }
}
