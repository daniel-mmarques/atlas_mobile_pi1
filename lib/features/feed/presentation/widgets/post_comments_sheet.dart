import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/feed/data/posts_repository.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post_comment.dart';
import 'package:atlas_mobile_pi1/features/feed/presentation/widgets/feed_avatar.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:atlas_mobile_pi1/ui/components/app_action_button.dart';
import 'package:atlas_mobile_pi1/ui/components/atlas_sheet.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> showPostCommentsSheet(BuildContext context, Post post) {
  return showAtlasSheet<void>(
    context: context,
    builder: (_) => PostCommentsSheet(post: post),
  );
}

class PostCommentsSheet extends StatefulWidget {
  const PostCommentsSheet({super.key, required this.post});

  final Post post;

  @override
  State<PostCommentsSheet> createState() => _PostCommentsSheetState();
}

class _PostCommentsSheetState extends State<PostCommentsSheet> {
  final _text = TextEditingController();
  bool _sending = false;
  late int _commentCount;

  @override
  void initState() {
    super.initState();
    _commentCount = widget.post.comments;
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _text.text.trim();
    final uid = context.read<AuthService>().user?.uid;
    if (text.isEmpty || uid == null || _sending) return;

    setState(() => _sending = true);
    final nextCount = _commentCount + 1;
    try {
      await context.read<PostsRepository>().addComment(
            postId: widget.post.id,
            userId: uid,
            text: text,
            comments: nextCount,
          );
      if (!mounted) return;
      _text.clear();
      setState(() => _commentCount = nextCount);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = context.read<PostsRepository>();
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.62,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.lg,
                AppSpacing.pageHorizontal,
                AppSpacing.sm,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.feedCommentsTitle,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Expanded(
              child: StreamBuilder<List<PostComment>>(
                stream: repo.watchComments(widget.post.id),
                builder: (context, snapshot) {
                  final comments = snapshot.data ?? const <PostComment>[];
                  if (comments.length > _commentCount) {
                    _commentCount = comments.length;
                  }
                  if (comments.isEmpty) {
                    return Center(child: Text(l10n.feedCommentsEmpty));
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.pageHorizontal,
                    ),
                    itemCount: comments.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      final comment = comments[index];
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FeedAvatar(
                            photoUrl: comment.userPhotoUrl,
                            label: comment.displayHandle,
                            radius: 16,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  comment.displayHandle,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(comment.text),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.sm,
                AppSpacing.pageHorizontal,
                AppSpacing.md,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _text,
                      minLines: 1,
                      maxLines: 3,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: l10n.feedCommentHint,
                        filled: true,
                        fillColor: AppColors.component(context),
                        border: OutlineInputBorder(
                          borderRadius: AppRadii.pill,
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AppActionButton(
                    label: l10n.feedPublish,
                    bold: true,
                    shrinkWrap: true,
                    size: AppActionButtonSize.sm,
                    borderRadius: AppRadii.pill,
                    onTap: _sending ? null : _send,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
