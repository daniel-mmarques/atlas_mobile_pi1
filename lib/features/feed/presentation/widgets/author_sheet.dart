import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/feed/data/posts_repository.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/followed_user.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post.dart';
import 'package:atlas_mobile_pi1/features/feed/presentation/widgets/feed_avatar.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:atlas_mobile_pi1/ui/components/app_action_button.dart';
import 'package:atlas_mobile_pi1/ui/components/atlas_sheet.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> showPostAuthorSheet(BuildContext context, Post post) {
  return showAtlasSheet<void>(
    context: context,
    builder: (_) => PostAuthorSheet(post: post),
  );
}

class PostAuthorSheet extends StatelessWidget {
  const PostAuthorSheet({super.key, required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final viewerId = context.select<AuthService, String?>((a) => a.user?.uid);
    final repo = context.read<PostsRepository>();
    final isSelf = viewerId != null && viewerId == post.userId;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageHorizontal,
        AppSpacing.lg,
        AppSpacing.pageHorizontal,
        AppSpacing.sheetPaddingB,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FeedAvatar(
            photoUrl: post.userPhotoUrl,
            label: post.displayHandle,
            radius: 36,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            post.displayHandle,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (!isSelf && viewerId != null) ...[
            const SizedBox(height: AppSpacing.lg),
            StreamBuilder<List<FollowedUser>>(
              stream: repo.watchFollowing(viewerId),
              builder: (context, snapshot) {
                final following = snapshot.data
                        ?.any((person) => person.id == post.userId) ??
                    false;
                return AppActionButton(
                  label: following ? l10n.feedFollowingAction : l10n.feedFollow,
                  bold: true,
                  size: AppActionButtonSize.lg,
                  borderRadius: AppRadii.pill,
                  outlined: following,
                  onTap: () {
                    if (following) {
                      repo.unfollow(
                        followerId: viewerId,
                        followingId: post.userId,
                      );
                    } else {
                      repo.follow(
                        followerId: viewerId,
                        followingId: post.userId,
                      );
                    }
                  },
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
