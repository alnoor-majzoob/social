import 'package:flutter/material.dart';

class CommentDeleteConfirmDialog extends StatelessWidget {
  const CommentDeleteConfirmDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete comment?'),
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
