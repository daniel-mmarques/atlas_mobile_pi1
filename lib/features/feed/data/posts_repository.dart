import 'package:atlas_mobile_pi1/core/dataconnect/dc_helpers.dart';
import 'package:atlas_mobile_pi1/dataconnect_generated/atlas.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/followed_user.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post_comment.dart';

abstract class PostsRepository {
  Stream<List<Post>> watchPublicPosts({
    required String viewerId,
    int limit = 20,
  });

  Stream<List<Post>> watchPostsByAuthors({
    required String viewerId,
    required List<String> userIds,
    int limit = 20,
  });

  Stream<List<Post>> watchFollowingPosts({
    required String viewerId,
    int limit = 20,
  });

  Stream<List<FollowedUser>> watchFollowing(String followerId);

  Stream<List<PostComment>> watchComments(String postId);

  Future<void> createPost({
    required String userId,
    required String caption,
    required String workoutName,
    required List<String> imageUrls,
    required int volume,
    required int durationSeconds,
    bool isPublic = true,
  });

  Future<void> setLiked({
    required String postId,
    required String userId,
    required bool liked,
    required int likes,
  });

  Future<void> addComment({
    required String postId,
    required String userId,
    required String text,
    required int comments,
  });

  Future<void> follow({
    required String followerId,
    required String followingId,
  });

  Future<void> unfollow({
    required String followerId,
    required String followingId,
  });
}

class PostsRepositoryImpl implements PostsRepository {
  PostsRepositoryImpl({AtlasConnector? connector})
      : _dc = connector ?? AtlasConnector.instance;

  final AtlasConnector _dc;

  Post _mapListed({
    required String id,
    required String userId,
    required String? name,
    required String? username,
    required String? photoUrl,
    required String caption,
    required String workoutName,
    required String imageUrl,
    required List<String>? imageUrls,
    required int likes,
    required int comments,
    required int volume,
    required int durationSeconds,
    required bool isPublic,
    required DateTime createdAt,
    required bool likedByMe,
    required List<FollowedUser> recentLikes,
    required PostComment? latestComment,
  }) {
    return Post(
      id: id,
      userId: userId,
      userName: name?.trim().isNotEmpty == true ? name!.trim() : 'User',
      username: username ?? '',
      userPhotoUrl: photoUrl ?? '',
      caption: caption,
      workoutName: workoutName,
      imageUrl: imageUrl,
      imageUrls: imageUrls ?? const [],
      likes: likes,
      comments: comments,
      volume: volume,
      durationSeconds: durationSeconds,
      isPublic: isPublic,
      createdAt: createdAt,
      likedByMe: likedByMe,
      recentLikes: recentLikes,
      latestComment: latestComment,
    );
  }

  FollowedUser _person({
    required String id,
    required String? name,
    required String? username,
    required String? photoUrl,
  }) {
    return FollowedUser(
      id: id,
      name: name?.trim().isNotEmpty == true ? name!.trim() : 'User',
      username: username ?? '',
      photoUrl: photoUrl ?? '',
    );
  }

  PostComment _comment({
    required String text,
    required DateTime createdAt,
    required String userId,
    required String? name,
    required String? username,
    required String? photoUrl,
  }) {
    return PostComment(
      id: '',
      userId: userId,
      userName: name?.trim().isNotEmpty == true ? name!.trim() : 'User',
      username: username ?? '',
      userPhotoUrl: photoUrl ?? '',
      text: text,
      createdAt: createdAt,
    );
  }

  Post _mapPublic(ListPublicPostsPosts post) {
    final comment = post.latestComment.isEmpty ? null : post.latestComment.first;
    return _mapListed(
      id: post.id,
      userId: post.user.id,
      name: post.user.name,
      username: post.user.username,
      photoUrl: post.user.photoUrl,
      caption: post.caption,
      workoutName: post.workoutName,
      imageUrl: post.imageUrl,
      imageUrls: post.imageUrls,
      likes: post.likes,
      comments: post.comments,
      volume: post.volume,
      durationSeconds: post.durationSeconds,
      isPublic: post.isPublic,
      createdAt: fromDcTimestamp(post.createdAt) ?? DateTime.now(),
      likedByMe: post.likedByViewer.isNotEmpty,
      recentLikes: post.recentLikes
          .map(
            (like) => _person(
              id: like.user.id,
              name: like.user.name,
              username: like.user.username,
              photoUrl: like.user.photoUrl,
            ),
          )
          .toList(),
      latestComment: comment == null
          ? null
          : _comment(
              text: comment.text,
              createdAt: fromDcTimestamp(comment.createdAt) ?? DateTime.now(),
              userId: comment.user.id,
              name: comment.user.name,
              username: comment.user.username,
              photoUrl: comment.user.photoUrl,
            ),
    );
  }

  Post _mapByAuthor(ListPostsByAuthorsPosts post) {
    final comment = post.latestComment.isEmpty ? null : post.latestComment.first;
    return _mapListed(
      id: post.id,
      userId: post.user.id,
      name: post.user.name,
      username: post.user.username,
      photoUrl: post.user.photoUrl,
      caption: post.caption,
      workoutName: post.workoutName,
      imageUrl: post.imageUrl,
      imageUrls: post.imageUrls,
      likes: post.likes,
      comments: post.comments,
      volume: post.volume,
      durationSeconds: post.durationSeconds,
      isPublic: post.isPublic,
      createdAt: fromDcTimestamp(post.createdAt) ?? DateTime.now(),
      likedByMe: post.likedByViewer.isNotEmpty,
      recentLikes: post.recentLikes
          .map(
            (like) => _person(
              id: like.user.id,
              name: like.user.name,
              username: like.user.username,
              photoUrl: like.user.photoUrl,
            ),
          )
          .toList(),
      latestComment: comment == null
          ? null
          : _comment(
              text: comment.text,
              createdAt: fromDcTimestamp(comment.createdAt) ?? DateTime.now(),
              userId: comment.user.id,
              name: comment.user.name,
              username: comment.user.username,
              photoUrl: comment.user.photoUrl,
            ),
    );
  }

  @override
  Stream<List<Post>> watchPublicPosts({
    required String viewerId,
    int limit = 20,
  }) {
    return subscribeMapped(
      () => _dc.listPublicPosts(viewerId: viewerId).limit(limit).ref(),
      (ListPublicPostsData data) => data.posts.map(_mapPublic).toList(),
    );
  }

  @override
  Stream<List<Post>> watchPostsByAuthors({
    required String viewerId,
    required List<String> userIds,
    int limit = 20,
  }) {
    return subscribeMapped(
      () => _dc
          .listPostsByAuthors(userIds: userIds, viewerId: viewerId)
          .limit(limit)
          .ref(),
      (ListPostsByAuthorsData data) => data.posts.map(_mapByAuthor).toList(),
    );
  }

  @override
  Stream<List<Post>> watchFollowingPosts({
    required String viewerId,
    int limit = 20,
  }) {
    return watchFollowing(viewerId).asyncExpand((people) {
      final ids = people.map((person) => person.id).toList();
      if (ids.isEmpty) return Stream.value(const <Post>[]);
      return watchPostsByAuthors(
        viewerId: viewerId,
        userIds: ids,
        limit: limit,
      );
    });
  }

  @override
  Stream<List<FollowedUser>> watchFollowing(String followerId) {
    return subscribeMapped(
      () => _dc.listFollowing(followerId: followerId).ref(),
      (ListFollowingData data) => data.follows
          .map(
            (row) => FollowedUser(
              id: row.following.id,
              name: row.following.name?.trim().isNotEmpty == true
                  ? row.following.name!.trim()
                  : 'User',
              username: row.following.username ?? '',
              photoUrl: row.following.photoUrl ?? '',
            ),
          )
          .toList(),
    );
  }

  @override
  Stream<List<PostComment>> watchComments(String postId) {
    return subscribeMapped(
      () => _dc.listPostComments(postId: postId).ref(),
      (ListPostCommentsData data) => data.postComments
          .map(
            (row) => PostComment(
              id: row.id,
              userId: row.user.id,
              userName: row.user.name?.trim().isNotEmpty == true
                  ? row.user.name!.trim()
                  : 'User',
              username: row.user.username ?? '',
              userPhotoUrl: row.user.photoUrl ?? '',
              text: row.text,
              createdAt: fromDcTimestamp(row.createdAt) ?? DateTime.now(),
            ),
          )
          .toList(),
    );
  }

  @override
  Future<void> createPost({
    required String userId,
    required String caption,
    required String workoutName,
    required List<String> imageUrls,
    required int volume,
    required int durationSeconds,
    bool isPublic = true,
  }) async {
    await _dc
        .createPost(
          userId: userId,
          caption: caption,
          workoutName: workoutName,
          imageUrls: imageUrls,
          volume: volume,
          durationSeconds: durationSeconds,
          isPublic: isPublic,
        )
        .execute();
  }

  @override
  Future<void> setLiked({
    required String postId,
    required String userId,
    required bool liked,
    required int likes,
  }) async {
    if (liked) {
      await _dc.insertPostLike(postId: postId, userId: userId).execute();
    } else {
      await _dc.deletePostLike(postId: postId, userId: userId).execute();
    }
    final safeLikes = likes < 0 ? 0 : likes;
    await _dc.setPostLikeCount(id: postId, likes: safeLikes).execute();
  }

  @override
  Future<void> addComment({
    required String postId,
    required String userId,
    required String text,
    required int comments,
  }) async {
    await _dc
        .addPostComment(postId: postId, userId: userId, text: text)
        .execute();
    final safeComments = comments < 0 ? 0 : comments;
    await _dc
        .setPostCommentCount(id: postId, comments: safeComments)
        .execute();
  }

  @override
  Future<void> follow({
    required String followerId,
    required String followingId,
  }) {
    return _dc
        .followUser(followerId: followerId, followingId: followingId)
        .execute();
  }

  @override
  Future<void> unfollow({
    required String followerId,
    required String followingId,
  }) {
    return _dc
        .unfollowUser(followerId: followerId, followingId: followingId)
        .execute();
  }
}
