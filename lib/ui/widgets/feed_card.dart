import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/feed/data/post_image_codec.dart';
import 'package:atlas_mobile_pi1/features/feed/data/posts_repository.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post_comment.dart';
import 'package:atlas_mobile_pi1/features/feed/presentation/widgets/feed_avatar.dart';
import 'package:atlas_mobile_pi1/features/feed/presentation/widgets/post_comments_sheet.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class FeedCard extends StatefulWidget {
  const FeedCard({
    super.key,
    required this.post,
    required this.followingIds,
  });

  final Post post;
  final Set<String> followingIds;

  @override
  State<FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<FeedCard> {
  bool? _likedOverride;
  int? _likesOverride;
  bool? _followOverride;
  int _page = 0;
  bool _likeBusy = false;
  bool _followBusy = false;

  Post get _post => widget.post;

  bool get _liked => _likedOverride ?? _post.likedByMe;

  int get _likes => _likesOverride ?? _post.likes;

  bool get _following =>
      _followOverride ?? widget.followingIds.contains(_post.userId);

  @override
  void didUpdateWidget(FeedCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.post.id != widget.post.id) {
      _page = 0;
      _likedOverride = null;
      _likesOverride = null;
      _followOverride = null;
      return;
    }
    if (_likedOverride != null &&
        widget.post.likedByMe == _likedOverride &&
        widget.post.likes == _likesOverride) {
      _likedOverride = null;
      _likesOverride = null;
    }
    final serverFollowing = widget.followingIds.contains(widget.post.userId);
    if (_followOverride != null && serverFollowing == _followOverride) {
      _followOverride = null;
    }
  }

  Future<void> _toggleLike() async {
    if (_likeBusy) return;
    final uid = context.read<AuthService>().user?.uid;
    if (uid == null) return;

    final nextLiked = !_liked;
    final nextLikes = nextLiked ? _likes + 1 : (_likes - 1).clamp(0, 1 << 30);
    setState(() {
      _likeBusy = true;
      _likedOverride = nextLiked;
      _likesOverride = nextLikes;
    });
    try {
      await context.read<PostsRepository>().setLiked(
            postId: _post.id,
            userId: uid,
            liked: nextLiked,
            likes: nextLikes,
          );
    } catch (_) {
      if (mounted) {
        setState(() {
          _likedOverride = null;
          _likesOverride = null;
        });
      }
    } finally {
      if (mounted) setState(() => _likeBusy = false);
    }
  }

  Future<void> _toggleFollow() async {
    if (_followBusy) return;
    final uid = context.read<AuthService>().user?.uid;
    if (uid == null || uid == _post.userId) return;

    final next = !_following;
    setState(() {
      _followBusy = true;
      _followOverride = next;
    });
    final repo = context.read<PostsRepository>();
    try {
      if (next) {
        await repo.follow(followerId: uid, followingId: _post.userId);
      } else {
        await repo.unfollow(followerId: uid, followingId: _post.userId);
      }
    } catch (_) {
      if (mounted) setState(() => _followOverride = null);
    } finally {
      if (mounted) setState(() => _followBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    final post = _post;
    final photos = post.photos;
    final body = post.body.trim();
    final viewerId = context.select<AuthService, String?>((a) => a.user?.uid);
    final isSelf = viewerId != null && viewerId == post.userId;
    final muted = AppColors.textSecondary(context);
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return RepaintBoundary(
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.md,
            AppSpacing.pageHorizontal,
            0,
          ),
          child: Row(
            children: [
              FeedAvatar(
                photoUrl: post.userPhotoUrl,
                label: post.publicName,
                radius: 22,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.publicName,
                      style: TextStyle(
                        color: onSurface,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      feedRelativeTime(l10n, post.createdAt),
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              if (!isSelf && viewerId != null)
                TextButton(
                  onPressed: _followBusy ? null : _toggleFollow,
                  style: TextButton.styleFrom(
                    foregroundColor: _following
                        ? muted
                        : AppColors.accentOf(context),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    minimumSize: const Size(44, 44),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    _following
                        ? l10n.feedFollowingAction
                        : '+ ${l10n.feedFollow}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.md,
            AppSpacing.pageHorizontal,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                post.headline,
                style: TextStyle(
                  color: onSurface,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (body.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  body,
                  style: TextStyle(color: onSurface, fontSize: 16),
                ),
              ],
              if (post.durationSeconds > 0 || post.volume > 0) ...[
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    if (post.durationSeconds > 0) ...[
                      _Stat(
                        label: l10n.feedStatTime,
                        value: feedDurationLabel(post.durationSeconds),
                      ),
                      const SizedBox(width: 28),
                    ],
                    if (post.volume > 0)
                      _Stat(
                        label: l10n.feedStatVolume,
                        value:
                            '${NumberFormat.decimalPattern(locale).format(post.volume)} ${l10n.commonKg}',
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        if (photos.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          _PhotoCarousel(
            photos: photos,
            page: _page,
            onPageChanged: (index) => setState(() => _page = index),
          ),
        ],
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.sm,
            AppSpacing.xs,
            AppSpacing.pageHorizontal,
            0,
          ),
          child: Row(
            children: [
              _CountAction(
                icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                count: '$_likes',
                color: _liked ? AppColors.accentOf(context) : onSurface,
                onTap: _toggleLike,
              ),
              _CountAction(
                icon: Icons.chat_bubble_outline,
                count: '${post.comments}',
                color: onSurface,
                onTap: () => showPostCommentsSheet(context, post),
              ),
            ],
          ),
        ),
        if (post.recentLikes.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageHorizontal,
              AppSpacing.xs,
              AppSpacing.pageHorizontal,
              0,
            ),
            child: _LikedByRow(post: post),
          ),
        if (post.latestComment != null)
          InkWell(
            onTap: () => showPostCommentsSheet(context, post),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.sm,
                AppSpacing.pageHorizontal,
                0,
              ),
              child: _CommentPreview(comment: post.latestComment!),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        Divider(
          height: 1,
          thickness: 0.5,
          color: AppColors.border(context).withValues(alpha: 0.55),
        ),
      ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary(context),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _PhotoCarousel extends StatelessWidget {
  const _PhotoCarousel({
    required this.photos,
    required this.page,
    required this.onPageChanged,
  });

  final List<String> photos;
  final int page;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = width * 1.15;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final cacheW = (width * dpr).round();
    final cacheH = (height * dpr).round();
    return SizedBox(
      height: height,
      width: width,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: photos.length,
            onPageChanged: onPageChanged,
            itemBuilder: (context, index) => _PostPhoto(
              source: photos[index],
              width: width,
              height: height,
              cacheWidth: cacheW,
              cacheHeight: cacheH,
            ),
          ),
          if (photos.length > 1)
            Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < photos.length; i++)
                    Container(
                      width: 7,
                      height: 7,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == page
                            ? AppColors.accentOf(context)
                            : Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _PostPhoto extends StatelessWidget {
  const _PostPhoto({
    required this.source,
    required this.width,
    required this.height,
    required this.cacheWidth,
    required this.cacheHeight,
  });

  final String source;
  final double width;
  final double height;
  final int cacheWidth;
  final int cacheHeight;

  @override
  Widget build(BuildContext context) {
    if (PostImageCodec.isRemoteUrl(source)) {
      return Image.network(
        source,
        fit: BoxFit.cover,
        width: width,
        height: height,
        cacheWidth: cacheWidth,
        cacheHeight: cacheHeight,
        filterQuality: FilterQuality.low,
        errorBuilder: (_, _, _) => _placeholder(context),
      );
    }

    final bytes = PostImageCodec.decodePostImageBytes(source);
    if (bytes == null) return _placeholder(context);

    return Image.memory(
      bytes,
      fit: BoxFit.cover,
      width: width,
      height: height,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
      filterQuality: FilterQuality.low,
      errorBuilder: (_, _, _) => _placeholder(context),
    );
  }

  Widget _placeholder(BuildContext context) {
    return ColoredBox(
      color: AppColors.component(context),
      child: SizedBox(
        width: width,
        height: height,
        child: Icon(
          Icons.broken_image_outlined,
          color: AppColors.textSecondary(context),
        ),
      ),
    );
  }
}

class _CountAction extends StatelessWidget {
  const _CountAction({
    required this.icon,
    required this.count,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String count;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(width: 6),
            Text(
              count,
              style: TextStyle(
                color: color,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LikedByRow extends StatelessWidget {
  const _LikedByRow({required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final people = post.recentLikes;
    final name = people.first.publicName;
    final label = post.likes > 1
        ? l10n.feedLikedByOthers(name)
        : l10n.feedLikedBy(name);

    return Row(
      children: [
        SizedBox(
          width: 18 + (people.length - 1) * 14,
          height: 22,
          child: Stack(
            children: [
              for (var i = 0; i < people.length; i++)
                Positioned(
                  left: i * 14,
                  child: FeedAvatar(
                    photoUrl: people[i].photoUrl,
                    label: people[i].publicName,
                    radius: 11,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}

class _CommentPreview extends StatelessWidget {
  const _CommentPreview({required this.comment});

  final PostComment comment;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = AppColors.textSecondary(context);
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FeedAvatar(
          photoUrl: comment.userPhotoUrl,
          label: comment.publicName,
          radius: 14,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: comment.publicName,
                      style: TextStyle(
                        color: onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: '  ${feedRelativeTime(l10n, comment.createdAt)}',
                      style: TextStyle(color: muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Text(
                comment.text,
                style: TextStyle(color: onSurface, fontSize: 15),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String feedRelativeTime(AppLocalizations l10n, DateTime time) {
  final delta = DateTime.now().difference(time);
  if (delta.inMinutes < 1) return l10n.feedTimeAgoNow;
  if (delta.inHours < 1) return l10n.feedTimeAgoMinutes(delta.inMinutes);
  if (delta.inDays < 1) return l10n.feedTimeAgoHours(delta.inHours);
  return l10n.feedTimeAgoDays(delta.inDays);
}

String feedDurationLabel(int seconds) {
  final duration = Duration(seconds: seconds);
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  if (hours > 0) return '${hours}h ${minutes}min';
  return '${minutes}min';
}
