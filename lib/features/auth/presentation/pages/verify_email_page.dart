import 'package:atlas_mobile_pi1/core/errors/auth_exception.dart';
import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_flow_scaffold.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_theme.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class VerifyEmailPage extends StatefulWidget {
  const VerifyEmailPage({super.key});

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage>
    with WidgetsBindingObserver {
  var _loading = false;
  DateTime? _lastResendAt;
  String? _notice;
  var _noticeIsError = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      context.read<AuthService>().reloadCurrentUser().then(
        (_) {},
        onError: (_, _) {},
      );
    }
  }

  void _showNotice(String message, {required bool isError}) {
    setState(() {
      _notice = message;
      _noticeIsError = isError;
    });
  }

  Future<void> _reloadAndCheck() async {
    final l10n = context.l10n;
    setState(() => _loading = true);
    try {
      await context.read<AuthService>().reloadCurrentUser();
      if (!mounted) return;
      if (context.read<AuthService>().needsEmailVerification) {
        _showNotice(l10n.authVerifyStillPending, isError: true);
      }
    } on AuthException catch (e) {
      if (mounted) _showNotice(e.message, isError: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resend() async {
    final now = DateTime.now();
    if (_lastResendAt != null &&
        now.difference(_lastResendAt!) < const Duration(seconds: 45)) {
      return;
    }

    setState(() => _loading = true);
    try {
      await context.read<AuthService>().sendEmailVerification();
      _lastResendAt = DateTime.now();
      if (mounted) {
        _showNotice(context.l10n.authVerifyResent, isError: false);
      }
    } on AuthException catch (e) {
      if (mounted) _showNotice(e.message, isError: true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthTheme(child: Builder(builder: (context) => _buildBody(context)));
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;
    final email = context.watch<AuthService>().user?.email ?? '';

    return AuthFlowScaffold(
      stepCount: 1,
      stepIndex: 0,
      showProgress: false,
      title: l10n.authVerifyTitle,
      subtitle: l10n.authVerifySubtitle(email),
      primaryLabel: l10n.authVerifyAlreadyDone,
      onPrimary: _loading ? null : _reloadAndCheck,
      primaryLoading: _loading,
      secondaryLabel: l10n.authVerifyResend,
      onSecondary: _loading ? null : _resend,
      footer: _notice == null
          ? null
          : Text(
              _notice!,
              style: TextStyle(
                color: _noticeIsError
                    ? AppColors.error
                    : AppColors.textSecondary(context),
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
      body: Align(
        alignment: Alignment.topLeft,
        child: Icon(
          Icons.mark_email_unread_outlined,
          size: 56,
          color: AppColors.accentOf(context),
        ),
      ),
    );
  }
}
