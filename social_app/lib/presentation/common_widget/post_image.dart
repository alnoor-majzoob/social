import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class PostImage extends StatelessWidget {
  final String url;

  const PostImage({
    super.key,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      clipBehavior: Clip.hardEdge,
      height: MediaQuery.of(context).size.height * 0.45,
      width: double.infinity,
      child: Image(
        image: NetworkImage(url),
        fit: BoxFit.cover,
        loadingBuilder: (context, child, chunk) {
          if (chunk == null) {
            return child;
          }

          return Shimmer(
            duration: const Duration(seconds: 1),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.45,
              width: double.infinity,
            ),
          );
        },
        errorBuilder: (context, _, __) {
          return Icon(
            CupertinoIcons.info,
            size: 45,
            color: Theme.of(context).colorScheme.surfaceTint,
          );
        },
      ),
    );
  }
}
