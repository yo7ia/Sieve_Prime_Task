import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prime_sieve_task/core/utils/text_extension.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/ui/login_page.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

class HomePage extends StatelessWidget {
  static const routeName = '/home';
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: AppStrings.homeTitle.asText(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: AppStrings.logoutTooltip,
            onPressed: () {
              context.read<AuthBloc>().add(AuthLoggedOut());
              Navigator.of(context).pushReplacementNamed(LoginPage.routeName);
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: BlocProvider(
            create: (_) => SieveBloc(),
            child: const SieveView(),
          ),
        ),
      ),
    );
  }
}

class SieveView extends StatefulWidget {
  const SieveView({super.key});
  @override
  State<SieveView> createState() => _SieveViewState();
}

class _SieveViewState extends State<SieveView>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _controller.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _startCalculation(BuildContext context) {
    final text = _controller.text.trim();
    final n = int.tryParse(text);
    if (n == null || n < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: AppStrings.enterValidInteger.asText(fontSize: 14)),
      );
      return;
    }
    context.read<SieveBloc>().add(SieveRequested(limit: n));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<SieveBloc, SieveState>(
      listener: (context, state) {
        if (state is SieveSuccess) _animController.forward(from: 0);
      },
      builder: (context, state) {
        final isLoading = state is SieveLoading;

        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                children: [
                  Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppStrings.primeGeneratorTitle.asText(
                            color: AppColors.primaryText,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),

                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _controller,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: AppStrings.enterUpperLimit,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () => _startCalculation(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryButton,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(
                              Icons.play_arrow_rounded,
                              color: AppColors.white,
                            ),
                            label:
                                (isLoading
                                        ? AppStrings.calculating
                                        : AppStrings.startCalculation)
                                    .asText(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(child: _buildResultSection(context, state)),
                ],
              ),
            ),
            if (isLoading) const _BlurOverlay(child: _LoadingOverlay()),
          ],
        );
      },
    );
  }

  Widget _buildResultSection(BuildContext context, SieveState state) {
    if (state is SieveInitial) {
      return Center(
        child: AppStrings.calculationHint.asText(color: AppColors.hintText),
      );
    } else if (state is SieveSuccess) {
      final primes = state.primes;

      return FadeTransition(
        opacity: _fadeAnim,
        child: Card(
          elevation: 10,
          margin: EdgeInsets.zero,
          color: AppColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                '${AppStrings.foundPrimes} ${primes.length} ${AppStrings.primesIn} ${state.limit}'
                    .asText(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                      textAlign: TextAlign.start,
                    ),
                '${AppStrings.timeTaken} ${state.durationMs} ms'.asText(
                  fontSize: 14,
                  color: Colors.black,
                  textAlign: TextAlign.start,
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          mainAxisSpacing: 6,
                          crossAxisSpacing: 6,
                          childAspectRatio: 2.4,
                        ),
                    itemCount: primes.length,
                    itemBuilder: (context, i) => Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.gridItemBackground,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: primes[i].toString().asText(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryAccent,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (state is SieveFailure) {
      return Center(
        child: '${AppStrings.errorPrefix} ${state.message}'.asText(
          color: AppColors.error,
          fontSize: 16,
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}

class _LoadingOverlay extends StatelessWidget {
  const _LoadingOverlay();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(color: AppColors.white),
        const SizedBox(height: 16),
        AppStrings.processingPrimes.asText(fontWeight: FontWeight.bold),
      ],
    );
  }
}

class _BlurOverlay extends StatelessWidget {
  final Widget child;
  const _BlurOverlay({required this.child});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            color: AppColors.overlayBackground,
            alignment: Alignment.center,
            child: child,
          ),
        ),
      ),
    );
  }
}
