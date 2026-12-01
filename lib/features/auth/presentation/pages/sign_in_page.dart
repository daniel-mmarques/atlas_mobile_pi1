import 'package:atlas_mobile_pi1/core/errors/auth_exception.dart';
import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/navigation/app_routes.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/validators/sign_up_validators.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_flow_scaffold.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_step_field.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

enum _LoginStep { email, password }

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  _LoginStep _step = _LoginStep.email;
  bool _obscurePassword = true;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_onChanged);
    _passwordController.addListener(_onChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusCurrent());
  }

  @override
  void dispose() {
    _emailController.removeListener(_onChanged);
    _passwordController.removeListener(_onChanged);
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _onChanged() {
    setState(() => _error = null);
  }

  void _focusCurrent() {
    final node = _step == _LoginStep.email ? _emailFocus : _passwordFocus;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) node.requestFocus();
    });
  }

  bool _stepValid(AppLocalizations l10n) {
    return switch (_step) {
      _LoginStep.email =>
        CreateUserValidators.email(_emailController.text, l10n) == null,
      _LoginStep.password =>
        CreateUserValidators.password(_passwordController.text, l10n) == null,
    };
  }

  String? _stepError(AppLocalizations l10n) {
    return switch (_step) {
      _LoginStep.email => CreateUserValidators.email(
        _emailController.text,
        l10n,
      ),
      _LoginStep.password => CreateUserValidators.password(
        _passwordController.text,
        l10n,
      ),
    };
  }

  void _goBack() {
    setState(() {
      _step = _LoginStep.email;
      _error = null;
    });
    _focusCurrent();
  }

  Future<void> _goNext() async {
    final l10n = context.l10n;
    final error = _stepError(l10n);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    if (_step == _LoginStep.email) {
      setState(() {
        _step = _LoginStep.password;
        _error = null;
      });
      _focusCurrent();
      return;
    }
    await _login();
  }

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context.read<AuthService>().login(
        _emailController.text,
        _passwordController.text,
      );
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _socialLogin(Future<void> Function() action) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await action();
      if (!mounted) return;
      final auth = context.read<AuthService>();
      if (auth.needsProfileSetup) {
        context.go(AppRoutes.signup);
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final valid = _stepValid(l10n);
    final isEmail = _step == _LoginStep.email;

    return AuthFlowScaffold(
      stepCount: _LoginStep.values.length,
      stepIndex: _step.index,
      title: isEmail ? l10n.authLoginEmailTitle : l10n.authLoginPasswordTitle,
      subtitle: isEmail
          ? l10n.authLoginEmailSubtitle
          : l10n.authLoginPasswordSubtitle,
      onBack: isEmail ? null : _goBack,
      primaryLabel: isEmail ? l10n.signUpNext : l10n.authLogin,
      onPrimary: _loading || !valid ? null : _goNext,
      primaryLoading: _loading,
      secondaryLabel: isEmail
          ? l10n.authCreateAccount
          : l10n.authForgotPassword,
      onSecondary: _loading
          ? null
          : () {
              if (isEmail) {
                context.push(AppRoutes.register);
                return;
              }
              context.push(
                AppRoutes.forgotPassword,
                extra: _emailController.text.trim(),
              );
            },
      footer: _error == null ? null : AuthFlowError(_error!),
      inlineLabel: isEmail ? l10n.authGoogle : null,
      inlineIcon: isEmail ? Icons.g_mobiledata_rounded : null,
      onInline: !isEmail || _loading
          ? null
          : () => _socialLogin(
              () => context.read<AuthService>().loginWithGoogle(),
            ),
      body: isEmail ? _emailBody(l10n) : _passwordBody(l10n),
    );
  }

  Widget _emailBody(AppLocalizations l10n) {
    return Align(
      alignment: Alignment.topLeft,
      child: AuthStepField(
        controller: _emailController,
        focusNode: _emailFocus,
        hint: l10n.authEmailHint,
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.done,
        autocorrect: false,
        enableSuggestions: false,
        fontSize: 24,
        onSubmitted: (_) => _goNext(),
      ),
    );
  }

  Widget _passwordBody(AppLocalizations l10n) {
    return Align(
      alignment: Alignment.topLeft,
      child: AuthStepField(
        controller: _passwordController,
        focusNode: _passwordFocus,
        hint: l10n.authPasswordHint,
        obscureText: _obscurePassword,
        fontSize: 28,
        letterSpacing: 1.5,
        onSubmitted: (_) => _goNext(),
        suffix: IconButton(
          onPressed: () {
            setState(() => _obscurePassword = !_obscurePassword);
          },
          icon: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: AppColors.textSecondary(context),
          ),
        ),
      ),
    );
  }
}
