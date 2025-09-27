// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PostMenu extends StatelessWidget {
  final VoidCallback? onViewComments;
  final VoidCallback? onViewLikes;
  final VoidCallback? onDeletePost;
  final bool isOwened;

  const PostMenu({
    super.key,
    this.onViewComments,
    this.onViewLikes,
    this.onDeletePost,
    this.isOwened = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: ListView(
        shrinkWrap: true,
        children: [
          ListTile(
            leading: const Icon(CupertinoIcons.heart_fill),
            title: const Text('View Likes'),
            onTap: onViewLikes,
          ),
          ListTile(
            leading: const Icon(CupertinoIcons.text_bubble_fill),
            title: const Text('View Comments'),
            onTap: onViewComments,
          ),
          if (isOwened)
            ListTile(
              leading: const Icon(CupertinoIcons.delete_left_fill),
              title: const Text('Delete Post'),
              onTap: onDeletePost,
            ),
        ],
      ),
    );
  }
}
