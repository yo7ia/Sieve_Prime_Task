import 'package:flutter_test/flutter_test.dart';
import 'package:prime_sieve_task/features/home/data/sieve_isolate.dart';

void main() {
  test('Sieve returns correct primes for small limits', () {
    final res = getPrimeNumbers(30);
    expect(res.primes, [2, 3, 5, 7, 11, 13, 17, 19, 23, 29]);
  });

  test('Sieve returns empty list for limit < 2', () {
    expect(getPrimeNumbers(1).primes, []);
    expect(getPrimeNumbers(0).primes, []);
  });

  test('Sieve includes large primes', () {
    final res = getPrimeNumbers(100);
    expect(res.primes.length, 25);
    expect(res.primes.first, 2);
    expect(res.primes.last, 97);
  });
}
