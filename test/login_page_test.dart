import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prime_sieve_task/features/auth/bloc/auth_bloc.dart';
import 'package:prime_sieve_task/features/auth/data/auth_repository.dart';
import 'package:prime_sieve_task/features/auth/ui/login_page.dart';

class FakeAuthRepo extends Fake implements AuthRepository {}

void main() {
  testWidgets('Login page shows required fields and button', (
    WidgetTester tester,
  ) async {
    final repo = FakeAuthRepo();
    final bloc = AuthBloc(authRepository: repo);

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(value: bloc, child: const LoginPage()),
      ),
    );

    expect(find.text('Login'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
