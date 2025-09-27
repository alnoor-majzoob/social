import 'package:flutter/material.dart';

Future<DateTime?> pickDate(BuildContext context,
        {DateTime? initialDate}) async =>
    showDatePicker(
      context: context,
      firstDate: DateTime(1800),
      lastDate: DateTime(DateTime.now().year - 5),
      initialDate: initialDate,
    );
