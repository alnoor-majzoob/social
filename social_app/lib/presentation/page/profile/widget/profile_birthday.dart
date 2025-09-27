import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:social_app/core/util/formatter/format_birthday_date.dart';

class ProfileBirthday extends StatelessWidget {
  final DateTime birthday;

  const ProfileBirthday({
    super.key,
    required this.birthday,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          CupertinoIcons.calendar,
          color: Theme.of(context).colorScheme.surfaceTint,
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          'Birthday',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          formatBirthdayDate(birthday, '-'),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
