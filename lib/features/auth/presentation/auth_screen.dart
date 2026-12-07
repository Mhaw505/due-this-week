import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/responsive_center.dart';
import '../domain/auth_validators.dart';
import 'session_provider.dart';
import 'widgets/auth_mode_switch.dart';

/// Screen 2 in design/index.html: sign in or create an account.
/// UI only for now. Firebase Authentication is connected in Phase 2.5.
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _classCodeController = TextEditingController();

  AuthMode _mode = AuthMode.createAccount;
  bool _obscurePassword = true;
  bool _submitted = false;

  bool get _isCreate => _mode == AuthMode.createAccount;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _classCodeController.dispose();
    super.dispose();
  }

  void _changeMode(AuthMode mode) {
    if (mode == _mode) return;
    _formKey.currentState?.reset();
    setState(() {
      _mode = mode;
      _submitted = false;
    });
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.welcome);
    }
  }

  void _submit() {
    setState(() => _submitted = true);
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    FocusScope.of(context).unfocus();
    // Phase 2.5: call Firebase Authentication here.
    // For now this signs in a demo student, so ownership can be tested.
    ref.read(sessionProvider.notifier).signInDemo(
          name: _isCreate ? _nameController.text.trim() : null,
        );
    context.go(AppRoutes.planner);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveCenter(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Form(
              key: _formKey,
              autovalidateMode: _submitted
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: _goBack,
                      tooltip: AppStrings.back,
                      icon: const Icon(Icons.arrow_back),
                    ),
                  ),
                  Text(
                    _isCreate
                        ? AppStrings.joinYourClass
                        : AppStrings.welcomeBack,
                    style: textTheme.headlineSmall?.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _isCreate
                        ? AppStrings.createSubtitle
                        : AppStrings.signInSubtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 18),
                  AuthModeSwitch(mode: _mode, onChanged: _changeMode),
                  if (_isCreate) ...[
                    const SizedBox(height: 14),
                    AppTextField(
                      label: AppStrings.nameLabel,
                      hint: AppStrings.nameHint,
                      controller: _nameController,
                      validator: AuthValidators.name,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                    ),
                  ],
                  const SizedBox(height: 14),
                  AppTextField(
                    label: AppStrings.emailLabel,
                    hint: AppStrings.emailHint,
                    controller: _emailController,
                    validator: AuthValidators.email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 14),
                  AppTextField(
                    label: AppStrings.passwordLabel,
                    hint: AppStrings.passwordHint,
                    controller: _passwordController,
                    validator: AuthValidators.password,
                    obscureText: _obscurePassword,
                    textInputAction:
                        _isCreate ? TextInputAction.next : TextInputAction.done,
                    onFieldSubmitted: _isCreate ? null : (_) => _submit(),
                    suffix: IconButton(
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                      tooltip: _obscurePassword
                          ? AppStrings.showPassword
                          : AppStrings.hidePassword,
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                  ),
                  if (_isCreate) ...[
                    const SizedBox(height: 14),
                    AppTextField(
                      label: AppStrings.classCodeLabel,
                      hint: AppStrings.classCodeHint,
                      helper: AppStrings.classCodeHelper,
                      controller: _classCodeController,
                      validator: AuthValidators.classCode,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                    ),
                  ],
                  const SizedBox(height: 22),
                  FilledButton(
                    onPressed: _submit,
                    child: Text(
                      _isCreate ? AppStrings.createAccount : AppStrings.signIn,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
