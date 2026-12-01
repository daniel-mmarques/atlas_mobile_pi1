import 'package:atlas_mobile_pi1/features/feed/domain/entities/followed_user.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post_comment.dart';

class Post {
  const Post({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPhotoUrl,
    required this.caption,
    required this.imageUrl,
    required this.likes,
    required this.comments,
    required this.createdAt,
    this.username = '',
    this.isPublic = true,
    this.volume = 0,
    this.durationSeconds = 0,
    this.workoutName = '',
    this.imageUrls = const [],
    this.likedByMe = false,
    this.recentLikes = const [],
    this.latestComment,
  });

  final String id;
  final String userId;
  final String userName;
  final String username;
  final String userPhotoUrl;
  final String caption;
  final String imageUrl;
  final int likes;
  final int comments;
  final DateTime createdAt;
  final bool isPublic;
  final int volume;
  final int durationSeconds;
  final String workoutName;
  final List<String> imageUrls;
  final bool likedByMe;
  final List<FollowedUser> recentLikes;
  final PostComment? latestComment;

  List<String> get photos {
    if (imageUrls.isNotEmpty) return imageUrls;
    if (imageUrl.isNotEmpty) return [imageUrl];
    return const [];
  }

  /// Nome do treino. Posts antigos guardavam o nome na caption.
  String get headline {
    final name = workoutName.trim();
    if (name.isNotEmpty) return name;
    return caption;
  }

  /// Texto livre. Vazio quando a caption antiga era só o nome do treino.
  String get body {
    if (workoutName.trim().isEmpty) return '';
    return caption;
  }

  String get displayHandle => feedDisplayHandle(
        username: username,
        userName: userName,
      );

  String get publicName => feedPublicName(
        username: username,
        userName: userName,
      );
}

String feedDisplayHandle({
  required String username,
  required String userName,
}) {
  final handle = username.trim();
  if (handle.isNotEmpty) {
    return handle.startsWith('@') ? handle : '@$handle';
  }
  return userName.isNotEmpty ? userName : 'User';
}

String feedPublicName({
  required String username,
  required String userName,
}) {
  final handle = username.trim();
  if (handle.isNotEmpty) {
    return handle.startsWith('@') ? handle.substring(1) : handle;
  }
  return userName.isNotEmpty ? userName : 'User';
}
