import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ProfileImage extends StatelessWidget {
  final String? url;
  final double size;
  final double iconSize;

  const ProfileImage({
    super.key,
    required this.url,
    this.size = 100,
    this.iconSize = 45,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        shape: BoxShape.circle,
      ),
      clipBehavior: Clip.hardEdge,
      height: size,
      width: size,
      child: Image(
        image: NetworkImage(url ?? ''),
        fit: BoxFit.cover,
        loadingBuilder: (context, child, chunk) {
          if (chunk == null) {
            return child;
          }

          return Shimmer(
            duration: const Duration(seconds: 1),
            child: SizedBox(
              width: size,
              height: size,
            ),
          );
        },
        errorBuilder: (context, _, __) {
          return Icon(
            CupertinoIcons.person_fill,
            size: iconSize,
            color: Theme.of(context).colorScheme.surfaceTint,
          );
        },
      ),
    );
  }
}
