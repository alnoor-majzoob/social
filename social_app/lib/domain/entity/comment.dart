import 'package:social_app/domain/entity/profile.dart';

class Comment {
  final String id;
  final String content;
  final Profile profile;
  final String postId;

  Comment({
    required this.id,
    required this.content,
    required this.profile,
    required this.postId,
  });
}
