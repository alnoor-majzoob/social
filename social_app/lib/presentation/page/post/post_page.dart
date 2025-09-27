import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/presentation/common_widget/loader.dart';
import 'package:social_app/presentation/page/post/cubit/post_cubit.dart';
import 'package:social_app/presentation/page/post/widget/timeline_post_tile.dart';

class PostPage extends StatelessWidget {
  const PostPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostCubit, PostState>(
      builder: (contetx, state) {
        if (state is PostLoadingState) {
          return const Loader();
        } else if (state is PostLoadedState) {
          if (state.postsPage.items.isEmpty) {
            return const Center(
              child: Text('There is no posts'),
            );
          } else {
            return ListView.builder(
              itemCount: state.postsPage.items.length,
              itemBuilder: (context, index) {
                final post = state.postsPage.items[index];

                return TimelinePostTile(
                  post: post,
                  onTap: () => viewPost(context, post.id, index),
                  onTapLike: () =>
                      context.read<PostCubit>().toggleLike(post, index),
                  onTapComment: () => viewPost(context, post.id, index),
                );
              },
            );
          }
        } else if (state is PostErrorState) {
          return Center(
            child: Text(state.error),
          );
        }

        return const SizedBox();
      },
    );
  }

  viewPost(BuildContext context, String postId, int index) {
    Navigator.of(context).pushNamed('/post-view', arguments: {
      'index': index,
      'postId': postId,
    });
  }
}
