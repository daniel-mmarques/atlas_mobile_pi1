import 'package:atlas_mobile_pi1/core/errors/auth_exception.dart';
import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/navigation/app_routes.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/utils/date_formatters.dart';
import 'package:atlas_mobile_pi1/features/auth/domain/enums/activity_level.dart';
import 'package:atlas_mobile_pi1/features/auth/domain/enums/gender.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/validators/sign_up_validators.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_flow_scaffold.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_step_field.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

enum _RegisterStep {
  email,
  password,
  confirm,
  name,
  username,
  birth,
  gender,
  height,
  weight,
  activity,
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();
  final _nameFocus = FocusNode();
  final _usernameFocus = FocusNode();
  final _heightFocus = FocusNode();
  final _weightFocus = FocusNode();

  var _step = _RegisterStep.email;
  var _obscurePassword = true;
  var _obscureConfirm = true;
  DateTime? _birthDate;
  Gender? _gender;
  ActivityLevel? _activityLevel;
  var _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    for (final controller in [
      _emailController,
      _passwordController,
      _confirmController,
      _nameController,
      _usernameController,
      _heightController,
      _weightController,
    ]) {
      controller.addListener(_onChanged);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusCurrent());
  }

  @override
  void dispose() {
    for (final controller in [
      _emailController,
      _passwordController,
      _confirmController,
      _nameController,
      _usernameController,
      _heightController,
      _weightController,
    ]) {
      controller.removeListener(_onChanged);
      controller.dispose();
    }
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    _nameFocus.dispose();
    _usernameFocus.dispose();
    _heightFocus.dispose();
    _weightFocus.dispose();
    super.dispose();
  }

  void _onChanged() {
    setState(() => _error = null);
  }

  void _focusCurrent() {
    final node = switch (_step) {
      _RegisterStep.email => _emailFocus,
      _RegisterStep.password => _passwordFocus,
      _RegisterStep.confirm => _confirmFocus,
      _RegisterStep.name => _nameFocus,
      _RegisterStep.username => _usernameFocus,
      _RegisterStep.height => _heightFocus,
      _RegisterStep.weight => _weightFocus,
      _ => null,
    };
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (node == null) {
        FocusScope.of(context).unfocus();
      } else {
        node.requestFocus();
      }
    });
  }

  bool _stepValid(AppLocalizations l10n) => _stepError(l10n) == null;

  String? _stepError(AppLocalizations l10n) {
    return switch (_step) {
      _RegisterStep.email => CreateUserValidators.email(
        _emailController.text,
        l10n,
      ),
      _RegisterStep.password => CreateUserValidators.password(
        _passwordController.text,
        l10n,
      ),
      _RegisterStep.confirm => CreateUserValidators.confirmPassword(
        _confirmController.text,
        _passwordController.text,
        l10n,
      ),
      _RegisterStep.name => CreateUserValidators.names(
        _nameController.text,
        l10n,
      ),
      _RegisterStep.username => CreateUserValidators.username(
        _usernameController.text,
        l10n,
      ),
      _RegisterStep.birth => CreateUserValidators.age(
        _birthDate == null ? null : DateFormatters.formatDate(_birthDate!),
        l10n,
      ),
      _RegisterStep.gender => CreateUserValidators.gender(_gender, l10n),
      _RegisterStep.height => CreateUserValidators.height(
        _heightController.text,
        l10n,
      ),
      _RegisterStep.weight => CreateUserValidators.weight(
        _weightController.text,
        l10n,
      ),
      _RegisterStep.activity => CreateUserValidators.activityLevel(
        _activityLevel,
        l10n,
      ),
    };
  }

  void _leave() {
    if (context.canPop()) {
      context.pop();
      return;
    }
    context.go(AppRoutes.login);
  }

  void _goBack() {
    if (_step == _RegisterStep.email) {
      _leave();
      return;
    }
    setState(() {
      _step = _RegisterStep.values[_step.index - 1];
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
    if (_step != _RegisterStep.activity) {
      setState(() {
        _step = _RegisterStep.values[_step.index + 1];
        _error = null;
      });
      _focusCurrent();
      return;
    }
    await _register();
  }

  Future<void> _register() async {
    final l10n = context.l10n;
    final birthDate = _birthDate;
    final gender = _gender;
    final activityLevel = _activityLevel;
    if (birthDate == null || gender == null || activityLevel == null) {
      setState(() => _error = l10n.errorGeneric);
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context.read<AuthService>().register(
        email: _emailController.text,
        password: _passwordController.text,
        name: _nameController.text.trim(),
        username: _usernameController.text.trim(),
        birthDate: birthDate,
        gender: gender,
        height: double.parse(
          _heightController.text.trim().replaceAll(',', '.'),
        ),
        weight: double.parse(
          _weightController.text.trim().replaceAll(',', '.'),
        ),
        heightText: _heightController.text.trim(),
        weightText: _weightController.text.trim(),
        activityLevel: activityLevel,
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

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final firstDate = DateTime(today.year - 120, today.month, today.day);
    final lastDate = DateTime(today.year - 15, today.month, today.day);
    final picked = await showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
      initialDate:
          _birthDate ?? DateTime(today.year - 18, today.month, today.day),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _birthDate = picked;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final valid = _stepValid(l10n);
    final isEmail = _step == _RegisterStep.email;
    final isLast = _step == _RegisterStep.activity;

    return AuthFlowScaffold(
      stepCount: _RegisterStep.values.length,
      stepIndex: _step.index,
      title: switch (_step) {
        _RegisterStep.email => l10n.authRegisterEmailTitle,
        _RegisterStep.password => l10n.authRegisterPasswordTitle,
        _RegisterStep.confirm => l10n.authRegisterConfirmTitle,
        _RegisterStep.name => l10n.signUpNameTitle,
        _RegisterStep.username => l10n.signUpUsernameTitle,
        _RegisterStep.birth => l10n.signUpBirthTitle,
        _RegisterStep.gender => l10n.signUpGenderTitle,
        _RegisterStep.height => l10n.signUpHeightTitle,
        _RegisterStep.weight => l10n.signUpWeightTitle,
        _RegisterStep.activity => l10n.signUpActivityTitle,
      },
      subtitle: switch (_step) {
        _RegisterStep.email => l10n.authRegisterEmailSubtitle,
        _RegisterStep.password => l10n.authRegisterPasswordSubtitle,
        _RegisterStep.confirm => l10n.authRegisterConfirmSubtitle,
        _RegisterStep.name => l10n.signUpNameSubtitle,
        _RegisterStep.username => l10n.signUpUsernameSubtitle,
        _RegisterStep.birth => l10n.signUpBirthSubtitle,
        _RegisterStep.gender => l10n.signUpGenderSubtitle,
        _RegisterStep.height => l10n.signUpHeightSubtitle,
        _RegisterStep.weight => l10n.signUpWeightSubtitle,
        _RegisterStep.activity => l10n.signUpActivitySubtitle,
      },
      onBack: _loading ? null : _goBack,
      primaryLabel: isLast ? l10n.authCreateAccount : l10n.signUpNext,
      onPrimary: _loading || !valid ? null : _goNext,
      primaryLoading: _loading,
      footer: _error == null ? null : AuthFlowError(_error!),
      inlineLabel: isEmail ? l10n.authGoogle : null,
      inlineIcon: isEmail ? Icons.g_mobiledata_rounded : null,
      onInline: !isEmail || _loading
          ? null
          : () => _socialLogin(
              () => context.read<AuthService>().loginWithGoogle(),
            ),
      body: switch (_step) {
        _RegisterStep.email => _emailBody(l10n),
        _RegisterStep.password => _secretField(
          controller: _passwordController,
          focusNode: _passwordFocus,
          hint: l10n.authPasswordHint,
          obscure: _obscurePassword,
          onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
        _RegisterStep.confirm => _secretField(
          controller: _confirmController,
          focusNode: _confirmFocus,
          hint: l10n.authConfirmPasswordHint,
          obscure: _obscureConfirm,
          onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
        ),
        _RegisterStep.name => _textStep(
          controller: _nameController,
          focusNode: _nameFocus,
          hint: l10n.signUpNameHint,
          textCapitalization: TextCapitalization.words,
        ),
        _RegisterStep.username => _textStep(
          controller: _usernameController,
          focusNode: _usernameFocus,
          hint: l10n.signUpUsernameHint,
          autocorrect: false,
          enableSuggestions: false,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9._@]')),
            TextInputFormatter.withFunction((oldValue, newValue) {
              return newValue.copyWith(text: newValue.text.toLowerCase());
            }),
          ],
        ),
        _RegisterStep.birth => _birthStep(l10n),
        _RegisterStep.gender => _choiceStep(
          options: Gender.values,
          selected: _gender,
          labelOf: (value) => value.label(l10n),
          onSelected: (value) => setState(() {
            _gender = value;
            _error = null;
          }),
        ),
        _RegisterStep.height => _textStep(
          controller: _heightController,
          focusNode: _heightFocus,
          hint: l10n.signUpHeightHint,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          fontSize: 36,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          ],
        ),
        _RegisterStep.weight => _textStep(
          controller: _weightController,
          focusNode: _weightFocus,
          hint: l10n.signUpWeightHint,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          fontSize: 36,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          ],
        ),
        _RegisterStep.activity => _choiceStep(
          options: ActivityLevel.values,
          selected: _activityLevel,
          labelOf: (value) => value.label(l10n),
          onSelected: (value) => setState(() {
            _activityLevel = value;
            _error = null;
          }),
        ),
      },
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

  Widget _secretField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Align(
      alignment: Alignment.topLeft,
      child: AuthStepField(
        controller: controller,
        focusNode: focusNode,
        hint: hint,
        obscureText: obscure,
        fontSize: 28,
        letterSpacing: 1.5,
        onSubmitted: (_) => _goNext(),
        suffix: IconButton(
          onPressed: onToggle,
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: AppColors.textSecondary(context),
          ),
        ),
      ),
    );
  }

  Widget _textStep({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    TextCapitalization textCapitalization = TextCapitalization.none,
    bool autocorrect = true,
    bool enableSuggestions = true,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    double fontSize = 28,
  }) {
    return Align(
      alignment: Alignment.topLeft,
      child: AuthStepField(
        controller: controller,
        focusNode: focusNode,
        hint: hint,
        textCapitalization: textCapitalization,
        autocorrect: autocorrect,
        enableSuggestions: enableSuggestions,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        fontSize: fontSize,
        onSubmitted: (_) => _goNext(),
      ),
    );
  }

  Widget _birthStep(AppLocalizations l10n) {
    final hasDate = _birthDate != null;
    return Align(
      alignment: Alignment.topLeft,
      child: GestureDetector(
        onTap: _loading ? null : _pickBirthDate,
        behavior: HitTestBehavior.opaque,
        child: Text(
          hasDate
              ? DateFormatters.formatDate(_birthDate!)
              : l10n.signUpBirthHint,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: hasDate
                ? AppColors.textPrimary(context)
                : AppColors.textSecondary(context).withValues(alpha: 0.7),
          ),
        ),
      ),
    );
  }

  Widget _choiceStep<T>({
    required List<T> options,
    required T? selected,
    required String Function(T value) labelOf,
    required ValueChanged<T> onSelected,
  }) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: options.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final value = options[index];
        final isSelected = value == selected;
        return Material(
          color: isSelected
              ? AppColors.accentOf(context).withValues(alpha: 0.16)
              : AppColors.component(context),
          borderRadius: AppRadii.md,
          child: InkWell(
            onTap: _loading ? null : () => onSelected(value),
            borderRadius: AppRadii.md,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                borderRadius: AppRadii.md,
                border: Border.all(
                  color: isSelected
                      ? AppColors.accentOf(context)
                      : AppColors.border(context),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Text(
                labelOf(value),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary(context),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
