import 'dart:async';

import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/auth/domain/entities/app_user.dart';
import 'package:atlas_mobile_pi1/features/feed/data/posts_repository.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/followed_user.dart';
import 'package:atlas_mobile_pi1/features/feed/presentation/widgets/feed_avatar.dart';
import 'package:atlas_mobile_pi1/features/messages/data/conversations_repository.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:atlas_mobile_pi1/ui/components/app_action_button.dart';
import 'package:atlas_mobile_pi1/ui/components/atlas_sheet_chrome.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FeedPeopleSearchPage extends StatefulWidget {
  const FeedPeopleSearchPage({super.key});

  @override
  State<FeedPeopleSearchPage> createState() => _FeedPeopleSearchPageState();
}

class _FeedPeopleSearchPageState extends State<FeedPeopleSearchPage> {
  final _query = TextEditingController();
  Timer? _debounce;
  List<AppUser> _results = const [];
  bool _searching = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _search(value);
    });
  }

  Future<void> _search(String value) async {
    final uid = context.read<AuthService>().user?.uid;
    if (value.trim().isEmpty) {
      if (mounted) setState(() => _results = const []);
      return;
    }
    setState(() => _searching = true);
    try {
      final users =
          await context.read<ConversationsRepository>().searchUsersByName(
                value,
                excludeUid: uid,
              );
      if (!mounted) return;
      setState(() {
        _results = users;
        _searching = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _searching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final viewerId = context.select<AuthService, String?>((a) => a.user?.uid);
    final repo = context.read<PostsRepository>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageHorizontal,
              ),
              child: Row(
                children: [
                  AtlasSheetNavIcon(
                    isDismiss: false,
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      l10n.feedSearchPeople,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.sm,
                AppSpacing.pageHorizontal,
                AppSpacing.md,
              ),
              child: TextField(
                controller: _query,
                onChanged: _onChanged,
                decoration: InputDecoration(
                  hintText: l10n.feedSearchHint,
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
            if (_searching) const LinearProgressIndicator(minHeight: 2),
            Expanded(
              child: viewerId == null
                  ? Center(child: Text(l10n.feedLoginRequired))
                  : StreamBuilder<List<FollowedUser>>(
                      stream: repo.watchFollowing(viewerId),
                      builder: (context, snapshot) {
                        final following = {
                          for (final person in snapshot.data ?? const <FollowedUser>[])
                            person.id,
                        };
                        return ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.pageHorizontal,
                          ),
                          itemCount: _results.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.md),
                          itemBuilder: (context, index) {
                            final user = _results[index];
                            final isFollowing = following.contains(user.id);
                            return Row(
                              children: [
                                FeedAvatar(
                                  photoUrl: user.photoUrl ?? '',
                                  label: user.displayLabel,
                                  radius: 22,
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Text(
                                    user.displayLabel,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                AppActionButton(
                                  label: isFollowing
                                      ? l10n.feedFollowingAction
                                      : l10n.feedFollow,
                                  bold: true,
                                  shrinkWrap: true,
                                  size: AppActionButtonSize.sm,
                                  borderRadius: AppRadii.pill,
                                  outlined: isFollowing,
                                  onTap: () {
                                    if (isFollowing) {
                                      repo.unfollow(
                                        followerId: viewerId,
                                        followingId: user.id,
                                      );
                                    } else {
                                      repo.follow(
                                        followerId: viewerId,
                                        followingId: user.id,
                                      );
                                    }
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
