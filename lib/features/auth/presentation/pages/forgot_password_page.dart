import 'package:atlas_mobile_pi1/core/errors/auth_exception.dart';
import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/validators/sign_up_validators.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_flow_scaffold.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_step_field.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_theme.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key, this.initialEmail});

  final String? initialEmail;

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  late final TextEditingController _emailController;
  final _emailFocus = FocusNode();
  var _loading = false;
  var _sent = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail ?? '');
    _emailController.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_sent) _emailFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _emailController.removeListener(_onChanged);
    _emailController.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  void _onChanged() {
    setState(() => _error = null);
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final error = CreateUserValidators.email(_emailController.text, l10n);
    if (error != null) {
      setState(() => _error = error);
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context.read<AuthService>().sendPasswordReset(
        _emailController.text,
      );
      if (mounted) setState(() => _sent = true);
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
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
    final emailValid =
        CreateUserValidators.email(_emailController.text, l10n) == null;

    return AuthFlowScaffold(
      stepCount: 1,
      stepIndex: 0,
      showProgress: false,
      title: l10n.authForgotPasswordTitle,
      subtitle: l10n.authForgotPasswordSubtitle,
      onBack: _loading ? null : () => context.pop(),
      primaryLabel: _sent
          ? l10n.authForgotPasswordBack
          : l10n.authForgotPasswordSend,
      onPrimary: _loading
          ? null
          : (_sent ? () => context.pop() : (emailValid ? _submit : null)),
      primaryLoading: _loading,
      footer: _error == null ? null : AuthFlowError(_error!),
      body: Align(
        alignment: Alignment.topLeft,
        child: _sent
            ? Text(
                l10n.authForgotPasswordSent,
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              )
            : AuthStepField(
                controller: _emailController,
                focusNode: _emailFocus,
                hint: l10n.authEmailHint,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                autocorrect: false,
                enableSuggestions: false,
                fontSize: 24,
                onSubmitted: (_) => _submit(),
              ),
      ),
    );
  }
}
