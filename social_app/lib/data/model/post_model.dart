import 'package:social_app/data/model/profile_model.dart';
import 'package:social_app/domain/entity/post.dart';

class PostModel extends Post {
  PostModel({
    required super.id,
    required super.caption,
    required super.image,
    required super.comments,
    required super.likes,
    required super.profile,
    required super.timestap,
    required super.userId,
    required super.likeByMe,
  });

  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      id: map['id'],
      caption: map['caption'],
      image: map['image'],
      comments: map['comments'],
      likes: map['likes'],
      profile: map['user'] is Map ? ProfileModel.fromMap(map['user']) : null,
      timestap: DateTime.parse(map['created_at']),
      userId: map['user'] is Map ? map['user']['id'] : map['user'],
      likeByMe: map['is_liked'],
    );
  }
}
