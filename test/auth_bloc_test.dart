import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:prime_sieve_task/features/auth/bloc/auth_bloc.dart';
import 'package:prime_sieve_task/features/auth/data/auth_repository.dart';

class TestAuthRepo extends Mock implements AuthRepository {}

void main() {
  late TestAuthRepo repo;
  setUp(() {
    repo = TestAuthRepo();
  });

  blocTest<AuthBloc, AuthState>(
    'Authenticated when login succeeds',
    build: () {
      when(
        () => repo.login(username: 'Yehia', password: 'Yehia@1234'),
      ).thenAnswer((_) async => 'token123');
      return AuthBloc(authRepository: repo);
    },
    act: (bloc) => bloc.add(
      const AuthLoginRequested(username: 'Yehia', password: 'Yehia@1234'),
    ),
    expect: () => [isA<AuthLoading>(), isA<Authenticated>()],
  );

  blocTest<AuthBloc, AuthState>(
    'AuthFailure when login fails',
    build: () {
      when(
        () => repo.login(username: 'YehiaXXX', password: 'Yehia1234'),
      ).thenThrow(AuthException('Wrong Credentials'));
      return AuthBloc(authRepository: repo);
    },
    act: (bloc) => bloc.add(
      const AuthLoginRequested(username: 'YehiaXXX', password: 'Yehia1234'),
    ),
    expect: () => [isA<AuthLoading>(), isA<AuthFailure>()],
  );
}
