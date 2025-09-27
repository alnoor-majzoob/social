import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/util/formatter/format_post_sub_counter.dart';
import 'package:social_app/domain/entity/post.dart';
import 'package:social_app/presentation/common_widget/post_image.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';
import 'package:social_app/presentation/page/post/cubit/post_cubit.dart';
import 'package:social_app/presentation/page/post/widget/post_delete_confirm_dialog.dart';
import 'package:social_app/presentation/page/post/widget/post_menu.dart';
import 'package:social_app/presentation/page/profile/widget/profile_image.dart';
import 'package:timeago/timeago.dart';

class TimelinePostTile extends StatelessWidget {
  final Post post;
  final VoidCallback? onTap;
  final VoidCallback? onTapLike;
  final VoidCallback? onTapComment;

  const TimelinePostTile({
    super.key,
    required this.post,
    this.onTap,
    this.onTapLike,
    this.onTapComment,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(7.5),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 25),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(35),
          color: Theme.of(context).colorScheme.surfaceContainerLow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: ProfileImage(
                url: post.profile?.image,
                size: 50,
                iconSize: 25,
              ),
              title: Text(
                post.profile!.fullName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.7),
                    ),
              ),
              subtitle: Text(
                format(post.timestap, allowFromNow: true),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.7),
                    ),
              ),
              trailing: IconButton(
                onPressed: () => showPostMenu(context, post),
                icon: const Icon(CupertinoIcons.ellipsis),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                post.caption,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      letterSpacing: 0.5,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Container(
              height: MediaQuery.of(context).size.height * 0.45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(35),
                color: Theme.of(context).colorScheme.surface,
              ),
              clipBehavior: Clip.hardEdge,
              child: PostImage(url: post.image),
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              children: [
                TextButton.icon(
                  onPressed: onTapLike,
                  icon: Icon(
                    post.likeByMe
                        ? CupertinoIcons.heart_fill
                        : CupertinoIcons.heart,
                    color: post.likeByMe
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                  label: Text(
                    formatPostSubCounter(post.likes),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                TextButton.icon(
                  onPressed: onTapComment,
                  icon: Icon(
                    CupertinoIcons.text_bubble_fill,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  label: Text(
                    formatPostSubCounter(post.comments),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  showPostMenu(BuildContext context, Post post) {
    showModalBottomSheet(
      enableDrag: true,
      context: context,
      builder: (context) => PostMenu(
        isOwened: post.userId == context.read<AuthCubit>().currentUser?.id,
        onViewLikes: () {
          Navigator.pop(context);
          Navigator.of(context).pushNamed('/post-likes', arguments: post.id);
        },
        onViewComments: () {},
        onDeletePost: () => showDeleteDialog(context, post.id),
      ),
    );
  }

  showDeleteDialog(BuildContext context, String id) async {
    final hasToDelete = await showDialog<bool>(
      context: context,
      builder: (context) => const PostDeleteConfirmDialog(),
    );

    if (hasToDelete == true) {
      Future.sync(() => Navigator.pop(context));
      Future.sync(() => context.read<PostCubit>().deletePost(id));
    }
  }
}
