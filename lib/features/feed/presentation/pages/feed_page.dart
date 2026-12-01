import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/navigation/app_routes.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/feed/data/posts_repository.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/followed_user.dart';
import 'package:atlas_mobile_pi1/features/feed/domain/entities/post.dart';
import 'package:atlas_mobile_pi1/features/feed/presentation/pages/feed_people_search_page.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:atlas_mobile_pi1/ui/components/loading_empty_list.dart';
import 'package:atlas_mobile_pi1/ui/components/platinum_icon_button.dart';
import 'package:atlas_mobile_pi1/ui/navigation/shell_tab_scope.dart';
import 'package:atlas_mobile_pi1/ui/widgets/feed/feed_section_switch.dart';
import 'package:atlas_mobile_pi1/ui/widgets/feed_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  static const _tabIndex = 3;

  FeedType _selectedFeed = FeedType.discover;
  String? _streamsForUid;
  Stream<List<FollowedUser>>? _following;
  Stream<List<Post>>? _discoverPosts;
  Stream<List<Post>>? _followingPosts;

  void _ensureStreams(String uid, PostsRepository postsRepo) {
    if (_streamsForUid == uid &&
        _following != null &&
        _discoverPosts != null &&
        _followingPosts != null) {
      return;
    }
    _streamsForUid = uid;
    _following = postsRepo.watchFollowing(uid);
    _discoverPosts = postsRepo.watchPublicPosts(viewerId: uid);
    _followingPosts = postsRepo.watchFollowingPosts(viewerId: uid);
  }

  void _clearStreams() {
    _streamsForUid = null;
    _following = null;
    _discoverPosts = null;
    _followingPosts = null;
  }

  @override
  Widget build(BuildContext context) {
    final uid = context.select<AuthService, String?>((a) => a.user?.uid);
    final postsRepo = context.read<PostsRepository>();
    final tabActive = ShellTabScope.isActive(context, _tabIndex);

    if (!tabActive || uid == null) {
      _clearStreams();
    } else {
      _ensureStreams(uid, postsRepo);
    }

    final l10n = context.l10n;
    final bottomClearance =
        AppSpacing.shellBottomInset + MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(
              height: AppSpacing.shellHeaderHeight,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageHorizontal,
                ),
                child: Row(
                  children: [
                    AppIconButton(
                      icon: Icons.search_rounded,
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const FeedPeopleSearchPage(),
                          ),
                        );
                      },
                      tooltip: l10n.feedSearchPeople,
                      iconSize: AppSpacing.iconMd,
                      backgroundColor: Colors.transparent,
                    ),
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: FeedSectionSwitch(
                            selected: _selectedFeed,
                            onChanged: (type) =>
                                setState(() => _selectedFeed = type),
                          ),
                        ),
                      ),
                    ),
                    AppIconButton(
                      icon: Icons.chat_bubble_outline_rounded,
                      onPressed: () => context.push(AppRoutes.messages),
                      tooltip: l10n.messagesTitle,
                      iconSize: AppSpacing.iconMd,
                      backgroundColor: Colors.transparent,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomClearance),
                child: uid == null
                    ? Padding(
                        key: const ValueKey('feed-auth'),
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Center(
                          child: Text(l10n.feedLoginRequired),
                        ),
                      )
                    : !tabActive
                        ? const SizedBox.shrink()
                        : StreamBuilder<List<FollowedUser>>(
                            stream: _following,
                            builder: (context, snapshot) {
                              final followingIds = {
                                for (final person
                                    in snapshot.data ?? const <FollowedUser>[])
                                  person.id,
                              };
                              return AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child: switch (_selectedFeed) {
                                  FeedType.discover => LoadingEmptyList<Post>(
                                      key: const ValueKey('discover'),
                                      stream: _discoverPosts!,
                                      emptyMessage: l10n.feedEmpty,
                                      keyBuilder: (post) => ValueKey(post.id),
                                      itemBuilder: (context, post) => FeedCard(
                                        post: post,
                                        followingIds: followingIds,
                                      ),
                                    ),
                                  FeedType.following => LoadingEmptyList<Post>(
                                      key: const ValueKey('following'),
                                      stream: _followingPosts!,
                                      emptyMessage: l10n.feedFollowingEmpty,
                                      keyBuilder: (post) => ValueKey(post.id),
                                      itemBuilder: (context, post) => FeedCard(
                                        post: post,
                                        followingIds: followingIds,
                                      ),
                                    ),
                                },
                              );
                            },
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
