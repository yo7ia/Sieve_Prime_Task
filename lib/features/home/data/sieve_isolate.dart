import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';

class SieveResult {
  final List<int> primes;
  SieveResult(this.primes);
}

SieveResult getPrimeNumbers(int limit) {
  if (limit < 2) return SieveResult([]);

  final sieve = Uint8List(limit + 1);
  sieve.fillRange(0, sieve.length, 1);
  sieve[0] = 0;
  sieve[1] = 0;

  final int max = sqrt(limit).floor();
  for (int i = 2; i <= max; i++) {
    for (int j = i * i; j <= limit; j += i) {
      sieve[j] = 0;
    }
  }

  final primes = <int>[];
  for (int i = 2; i <= limit; i++) {
    if (sieve[i] == 1) {
      primes.add(i);
    }
  }

  return SieveResult(primes);
}
