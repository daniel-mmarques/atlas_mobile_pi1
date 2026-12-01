import 'package:atlas_mobile_pi1/core/errors/auth_exception.dart';
import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/utils/date_formatters.dart';
import 'package:atlas_mobile_pi1/features/auth/domain/enums/activity_level.dart';
import 'package:atlas_mobile_pi1/features/auth/domain/enums/gender.dart';
import 'package:atlas_mobile_pi1/features/auth/domain/repositories/user_repository.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/validators/sign_up_validators.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_flow_scaffold.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_step_field.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

enum _ProfileStep { name, username, birth, gender, height, weight, activity }

class SignUpPage extends StatefulWidget {
  const SignUpPage({
    super.key,
    required this.uid,
    required this.usersRepository,
  });

  final String uid;
  final UserRepository usersRepository;

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _nameFocus = FocusNode();
  final _usernameFocus = FocusNode();
  final _heightFocus = FocusNode();
  final _weightFocus = FocusNode();

  var _step = _ProfileStep.name;
  DateTime? _birthDate;
  Gender? _gender;
  ActivityLevel? _activityLevel;
  var _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final draft = context.read<AuthService>().registerDraft;
    if (draft != null) {
      _nameController.text = draft.name;
      _usernameController.text = draft.username;
      _heightController.text = draft.heightText;
      _weightController.text = draft.weightText;
      _birthDate = draft.birthDate;
      _gender = draft.gender;
      _activityLevel = draft.activityLevel;
    }
    for (final controller in [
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
      _nameController,
      _usernameController,
      _heightController,
      _weightController,
    ]) {
      controller.removeListener(_onChanged);
      controller.dispose();
    }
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
      _ProfileStep.name => _nameFocus,
      _ProfileStep.username => _usernameFocus,
      _ProfileStep.height => _heightFocus,
      _ProfileStep.weight => _weightFocus,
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

  String? _stepError(AppLocalizations l10n) {
    return switch (_step) {
      _ProfileStep.name => CreateUserValidators.names(
        _nameController.text,
        l10n,
      ),
      _ProfileStep.username => CreateUserValidators.username(
        _usernameController.text,
        l10n,
      ),
      _ProfileStep.birth => CreateUserValidators.age(
        _birthDate == null ? null : DateFormatters.formatDate(_birthDate!),
        l10n,
      ),
      _ProfileStep.gender => CreateUserValidators.gender(_gender, l10n),
      _ProfileStep.height => CreateUserValidators.height(
        _heightController.text,
        l10n,
      ),
      _ProfileStep.weight => CreateUserValidators.weight(
        _weightController.text,
        l10n,
      ),
      _ProfileStep.activity => CreateUserValidators.activityLevel(
        _activityLevel,
        l10n,
      ),
    };
  }

  void _goBack() {
    if (_step == _ProfileStep.name) return;
    setState(() {
      _step = _ProfileStep.values[_step.index - 1];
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

    if (_step == _ProfileStep.username) {
      final available = await _usernameIsAvailable(l10n);
      if (!available || !mounted) return;
    }

    if (_step == _ProfileStep.activity) {
      await _completeRegistration();
      return;
    }

    setState(() {
      _step = _ProfileStep.values[_step.index + 1];
      _error = null;
    });
    _focusCurrent();
  }

  Future<bool> _usernameIsAvailable(AppLocalizations l10n) async {
    final requested = _usernameController.text.trim();
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final available = await widget.usersRepository.isUsernameAvailable(
        requested,
        excludeUid: widget.uid,
      );
      if (!mounted) return false;
      if (_usernameController.text.trim() != requested) return false;
      if (!available) {
        setState(() => _error = l10n.validationUsernameTaken);
        return false;
      }
      return true;
    } catch (_) {
      if (mounted) setState(() => _error = l10n.errorGeneric);
      return false;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _completeRegistration() async {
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
      final height = double.parse(
        _heightController.text.trim().replaceAll(',', '.'),
      );
      final weight = double.parse(
        _weightController.text.trim().replaceAll(',', '.'),
      );
      await widget.usersRepository.completeProfile(
        uid: widget.uid,
        name: _nameController.text.trim(),
        username: _usernameController.text.trim(),
        birthDate: birthDate,
        gender: gender,
        height: height,
        weight: weight,
        activityLevel: activityLevel,
      );
      if (mounted) context.read<AuthService>().clearRegisterDraft();
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = l10n.errorGeneric);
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
    final valid = _stepError(l10n) == null;
    final isLast = _step == _ProfileStep.activity;

    return AuthFlowScaffold(
      stepCount: _ProfileStep.values.length,
      stepIndex: _step.index,
      title: switch (_step) {
        _ProfileStep.name => l10n.signUpNameTitle,
        _ProfileStep.username => l10n.signUpUsernameTitle,
        _ProfileStep.birth => l10n.signUpBirthTitle,
        _ProfileStep.gender => l10n.signUpGenderTitle,
        _ProfileStep.height => l10n.signUpHeightTitle,
        _ProfileStep.weight => l10n.signUpWeightTitle,
        _ProfileStep.activity => l10n.signUpActivityTitle,
      },
      subtitle: switch (_step) {
        _ProfileStep.name => l10n.signUpNameSubtitle,
        _ProfileStep.username => l10n.signUpUsernameSubtitle,
        _ProfileStep.birth => l10n.signUpBirthSubtitle,
        _ProfileStep.gender => l10n.signUpGenderSubtitle,
        _ProfileStep.height => l10n.signUpHeightSubtitle,
        _ProfileStep.weight => l10n.signUpWeightSubtitle,
        _ProfileStep.activity => l10n.signUpActivitySubtitle,
      },
      onBack: _loading || _step == _ProfileStep.name ? null : _goBack,
      primaryLabel: isLast ? l10n.signUpFinish : l10n.signUpNext,
      onPrimary: _loading || !valid ? null : _goNext,
      primaryLoading: _loading,
      footer: _error == null ? null : AuthFlowError(_error!),
      body: switch (_step) {
        _ProfileStep.name => _textStep(
          controller: _nameController,
          focusNode: _nameFocus,
          hint: l10n.signUpNameHint,
          textCapitalization: TextCapitalization.words,
        ),
        _ProfileStep.username => _textStep(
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
        _ProfileStep.birth => _birthStep(l10n),
        _ProfileStep.gender => _choiceStep(
          options: Gender.values,
          selected: _gender,
          labelOf: (value) => value.label(l10n),
          onSelected: (value) => setState(() {
            _gender = value;
            _error = null;
          }),
        ),
        _ProfileStep.height => _textStep(
          controller: _heightController,
          focusNode: _heightFocus,
          hint: l10n.signUpHeightHint,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          fontSize: 36,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          ],
        ),
        _ProfileStep.weight => _textStep(
          controller: _weightController,
          focusNode: _weightFocus,
          hint: l10n.signUpWeightHint,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          fontSize: 36,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          ],
        ),
        _ProfileStep.activity => _choiceStep(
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
