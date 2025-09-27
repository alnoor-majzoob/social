import 'package:social_app/data/model/profile_model.dart';
import 'package:social_app/domain/entity/comment.dart';

class CommentModel extends Comment {
  CommentModel({
    required super.id,
    required super.content,
    required super.profile,
    required super.postId,
  });

  factory CommentModel.fromMap(Map<String, dynamic> map) {
    return CommentModel(
      id: map['id'],
      content: map['content'],
      profile: ProfileModel.fromMap(map['user']),
      postId: map['post_id'],
    );
  }
}
