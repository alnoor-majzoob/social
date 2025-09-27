import 'package:flutter/material.dart';

class PostDeleteConfirmDialog extends StatelessWidget {
  const PostDeleteConfirmDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete post?'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context, false);
          },
          child: const Text(
            'No',
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context, true);
          },
          child: const Text(
            'YES',
          ),
        ),
      ],
    );
  }
}
