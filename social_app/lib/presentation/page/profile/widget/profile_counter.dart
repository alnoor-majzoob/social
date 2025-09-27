// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:social_app/domain/entity/profile.dart';

class ProfileCounter extends StatelessWidget {
  final Profile profile;
  final VoidCallback? onViewFollowers;
  final VoidCallback? onViewFollowing;

  const ProfileCounter({
    super.key,
    required this.profile,
    this.onViewFollowers,
    this.onViewFollowing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onViewFollowers,
            child: _buildCounter(profile.followers, 'Followers', context)),
        const SizedBox(
          width: 6,
        ),
        _buildCounter(profile.postCounts, 'Posts', context),
        const SizedBox(
          width: 6,
        ),
        InkWell(
            onTap: onViewFollowing,
            borderRadius: BorderRadius.circular(12),
            child: _buildCounter(profile.following, 'Following', context)),
      ],
    );
  }

  Widget _buildCounter(int count, String caption, BuildContext context) {
    final width = _textWidth('1000 $caption');

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      width: width,
      child: Center(
        child: Column(
          children: [
            Text(
              count.toString(),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(
              height: 6,
            ),
            Text(
              caption,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.5),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  double _textWidth(String text) {
    final painter = TextPainter(
        text: TextSpan(text: text), textDirection: TextDirection.ltr)
      ..layout();
    return painter.width;
  }
}
