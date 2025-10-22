import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prime_sieve_task/core/constants/app_strings.dart';

import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/ui/login_page.dart';
import 'features/auth/ui/splash_page.dart';
import 'features/home/ui/home_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = RepositoryProvider.of<AuthRepository>(context);

    return BlocProvider(
      create: (_) =>
          AuthBloc(authRepository: authRepo)..add(AuthCheckRequested()),
      child: MaterialApp(
        title: AppStrings.homeTitle,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.indigo),
        home: const SplashPage(),
        routes: {
          LoginPage.routeName: (_) => const LoginPage(),
          HomePage.routeName: (_) => const HomePage(),
        },
      ),
    );
  }
}
