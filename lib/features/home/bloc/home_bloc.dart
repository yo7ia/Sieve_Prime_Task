import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prime_sieve_task/core/constants/app_strings.dart';

import '../../../core/utils/notification_helper.dart';
import '../data/sieve_isolate.dart';
import 'home_event.dart';
import 'home_state.dart';

class SieveBloc extends Bloc<SieveEvent, SieveState> {
  final NotificationService _notificationService = NotificationService();
  SieveBloc() : super(SieveInitial()) {
    on<SieveRequested>(_onRequested);
  }

  Future<void> _onRequested(
    SieveRequested event,
    Emitter<SieveState> emit,
  ) async {
    emit(SieveLoading());
    try {
      final start = DateTime.now();
      final result = await compute<int, SieveResult>(
        getPrimeNumbers,
        event.limit,
      );
      final duration = DateTime.now().difference(start).inMilliseconds;

      emit(
        SieveSuccess(
          limit: event.limit,
          primes: result.primes,
          durationMs: duration,
        ),
      );

      await _notificationService.showNotification(
        limit: event.limit,
        primesCount: result.primes.length,
      );
    } catch (e) {
      emit(SieveFailure('${AppStrings.calculationFailed} ${e.toString()}'));
    }
  }
}
