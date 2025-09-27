import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/util/show_snackbar.dart';
import 'package:social_app/domain/entity/comment.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/presentation/common_widget/loader.dart';
import 'package:social_app/presentation/page/post/cubit/comment_cubit.dart';
import 'package:social_app/presentation/page/post/cubit/post_cubit.dart';
import 'package:social_app/presentation/page/post/widget/comment_delete_confirm_dialog.dart';
import 'package:social_app/presentation/page/post/widget/comment_editor.dart';
import 'package:social_app/presentation/page/post/widget/timeline_post_tile.dart';
import 'package:social_app/presentation/page/profile/widget/profile_image.dart';

class PostViewPage extends StatelessWidget {
  final int index;

  const PostViewPage({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  BlocBuilder<PostCubit, PostState>(builder: (context, state) {
                    if (state is PostLoadedState) {
                      return TimelinePostTile(
                        post: state.postsPage.items[index],
                        onTapLike: () => context
                            .read<PostCubit>()
                            .toggleLike(state.postsPage.items[index]),
                      );
                    } else {
                      return const SizedBox();
                    }
                  }),
                  BlocConsumer<CommentCubit, CommentState>(
                      listener: (context, state) {
                    if (state is CommentErrorState) {
                      showSnackbar(context, state.error);
                    }
                  }, builder: (context, state) {
                    if (state is CommentLoadingState &&
                        state.prevData == null) {
                      return const Loader();
                    } else if (state is CommentLoadingState) {
                      return Column(
                        children: [
                          _buildCommentList(context, state.prevData!),
                          const Loader(),
                        ],
                      );
                    } else if (state is CommentLoadedState) {
                      return _buildCommentList(context, state.pageData);
                    } else {
                      return const SizedBox();
                    }
                  }),
                ],
              ),
            ),
          ),
          CommentEditor(
            onComment: (content) =>
                context.read<CommentCubit>().createComment(content),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentList(BuildContext context, PageData<Comment> pageData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 25, vertical: 15).copyWith(
            top: 25,
          ),
          child: const Text('Comments'),
        ),
        pageData.items.isEmpty
            ? const Center(
                child: Text('There is no comment.'),
              )
            : ListView.builder(
                itemCount: pageData.items.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final comment = pageData.items[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                    leading: ProfileImage(url: comment.profile.image),
                    title: Text(comment.profile.fullName),
                    subtitle: Text(comment.content),
                    trailing: IconButton(
                      onPressed: () =>
                          onDeleteComment(context, comment.id, index),
                      icon: const Icon(CupertinoIcons.delete_left_fill),
                    ),
                  );
                },
              ),
      ],
    );
  }

  void onDeleteComment(BuildContext context, String id, int index) async {
    final hasToDelet = await showDialog(
      context: context,
      builder: (context) => const CommentDeleteConfirmDialog(),
    );

    if (hasToDelet) {
      Future.sync(() => context.read<CommentCubit>().deleteComment(id, index));
    }
  }
}
