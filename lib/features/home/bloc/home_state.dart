import 'package:equatable/equatable.dart';

abstract class SieveState extends Equatable {
  const SieveState();
  @override
  List<Object?> get props => [];
}

class SieveInitial extends SieveState {}

class SieveLoading extends SieveState {}

class SieveSuccess extends SieveState {
  final int limit;
  final List<int> primes;
  final int durationMs;
  const SieveSuccess({
    required this.limit,
    required this.primes,
    required this.durationMs,
  });
  @override
  List<Object?> get props => [limit, primes, durationMs];
}

class SieveFailure extends SieveState {
  final String message;
  const SieveFailure(this.message);
  @override
  List<Object?> get props => [message];
}
