import 'package:flutter/material.dart';

class CommentEditor extends StatefulWidget {
  final void Function(String content) onComment;

  const CommentEditor({
    super.key,
    required this.onComment,
  });

  @override
  State<CommentEditor> createState() => _CommentEditorState();
}

class _CommentEditorState extends State<CommentEditor> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5)
          .copyWith(right: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(35),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: 'Enter text...',
              ),
              maxLines: 1,
            ),
          ),
          const SizedBox(
            width: 12,
          ),
          Material(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            shape: const CircleBorder(),
            child: IconButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  widget.onComment.call(controller.text);
                  controller.text = '';
                }
              },
              icon: const Icon(Icons.send_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
