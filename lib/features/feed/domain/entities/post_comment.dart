import 'package:atlas_mobile_pi1/features/feed/domain/entities/post.dart';

class PostComment {
  const PostComment({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPhotoUrl,
    required this.text,
    required this.createdAt,
    this.username = '',
  });

  final String id;
  final String userId;
  final String userName;
  final String username;
  final String userPhotoUrl;
  final String text;
  final DateTime createdAt;

  String get displayHandle => feedDisplayHandle(
        username: username,
        userName: userName,
      );

  String get publicName => feedPublicName(
        username: username,
        userName: userName,
      );
}
