import 'package:atlas_mobile_pi1/features/feed/domain/entities/post.dart';

class FollowedUser {
  const FollowedUser({
    required this.id,
    required this.name,
    required this.photoUrl,
    this.username = '',
  });

  final String id;
  final String name;
  final String username;
  final String photoUrl;

  String get displayHandle => feedDisplayHandle(
        username: username,
        userName: name,
      );

  String get publicName => feedPublicName(
        username: username,
        userName: name,
      );
}
