import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prime_sieve_task/core/utils/text_extension.dart';
import 'package:prime_sieve_task/features/auth/data/auth_repository.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../home/ui/home_page.dart';
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  static const routeName = '/login';
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;
  bool _showDemoInfo = false;
  late final AnimationController _animCtrl;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) return AppStrings.passwordRequired;
    if (v.length < 8) return AppStrings.passwordTooShort;
    final hasUpper = v.contains(RegExp(r'[A-Z]'));
    final hasLower = v.contains(RegExp(r'[a-z]'));
    final hasDigit = v.contains(RegExp(r'\d'));
    final hasSpecial = v.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    if (!(hasUpper && hasLower && hasDigit && hasSpecial)) {
      return AppStrings.passwordInvalid;
    }
    return null;
  }

  void _onLoginPressed() {
    if (!_formKey.currentState!.validate()) return;
    final username = _usernameCtrl.text.trim();
    final password = _passwordCtrl.text.trim();
    context.read<AuthBloc>().add(
      AuthLoginRequested(username: username, password: password),
    );
  }

  void _toggleDemoInfo() {
    setState(() {
      _showDemoInfo = !_showDemoInfo;
      if (_showDemoInfo) {
        _animCtrl.forward();
      } else {
        _animCtrl.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            Navigator.pushReplacementNamed(context, HomePage.routeName);
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final loading = state is AuthLoading;

          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.gradientStart, AppColors.gradientEnd],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 8),
                          AppStrings.welcomeBack.asText(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 6),
                          AppStrings.signInToContinue.asText(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),

                          const SizedBox(height: 28),
                          TextFormField(
                            controller: _usernameCtrl,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: AppStrings.usernameLabel,
                              prefixIcon: const Icon(Icons.person_outline),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? AppStrings.usernameRequired
                                : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _passwordCtrl,
                            obscureText: _obscure,
                            decoration: InputDecoration(
                              labelText: AppStrings.passwordLabel,
                              prefixIcon: const Icon(Icons.lock_outline),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () =>
                                    setState(() => _obscure = !_obscure),
                              ),
                            ),
                            validator: _validatePassword,
                          ),
                          const SizedBox(height: 28),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: loading ? null : _onLoginPressed,
                              child: loading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: AppColors.buttonText,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : AppStrings.login.asText(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.buttonText,
                                    ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          IconButton(
                            tooltip: AppStrings.showDemoTooltip,
                            onPressed: _toggleDemoInfo,
                            icon: Icon(
                              _showDemoInfo
                                  ? Icons.info_rounded
                                  : Icons.info_outline,
                              color: AppColors.demoIcon,
                            ),
                          ),
                          SizeTransition(
                            sizeFactor: _fadeAnim,
                            axisAlignment: -1,
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 250),
                              opacity: _showDemoInfo ? 1 : 0,
                              child: Container(
                                alignment: Alignment.center,
                                margin: const EdgeInsets.only(top: 8.0),
                                child: Column(
                                  children: [
                                    AppStrings.demoCredentials.asText(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                    "${AppStrings.usernameDemo} ${AuthRepository.mockUsername}"
                                        .asText(
                                          fontSize: 13,
                                          color: AppColors.textPrimary,
                                        ),
                                    "${AppStrings.passwordDemo} ${AuthRepository.mockPassword}"
                                        .asText(
                                          fontSize: 13,
                                          color: AppColors.textPrimary,
                                        ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
