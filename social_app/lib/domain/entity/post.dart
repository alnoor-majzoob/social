import 'package:social_app/domain/entity/profile.dart';

class Post {
  final String id;
  final String caption;
  final String image;
  final int comments;
  final int likes;
  final Profile? profile;
  final String userId;
  final DateTime timestap;
  final bool likeByMe;

  Post({
    required this.id,
    required this.caption,
    required this.image,
    required this.comments,
    required this.likes,
    required this.profile,
    required this.timestap,
    required this.userId,
    required this.likeByMe,
  });

  Post copyWith({
    String? id,
    String? caption,
    String? image,
    int? comments,
    int? likes,
    Profile? profile,
    String? userId,
    DateTime? timestap,
    bool? likeByMe,
  }) {
    return Post(
      id: id ?? this.id,
      caption: caption ?? this.caption,
      image: image ?? this.image,
      comments: comments ?? this.comments,
      likes: likes ?? this.likes,
      profile: profile ?? this.profile,
      userId: userId ?? this.userId,
      timestap: timestap ?? this.timestap,
      likeByMe: likeByMe ?? this.likeByMe,
    );
  }
}
