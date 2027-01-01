
import 'dart:math';

import '../lib/core/trie.dart';
import '../lib/core/hash_dictionary.dart';
import '../lib/analysis/password_checker.dart';

void main() {
  final trie = PrefixTree();
  final hash = HashDictionary();

  final commonWords = [
    'password',
    'admin',
    'welcome',
    'hello',
    'johan',
    'computer',
    'dragon',
    'qwerty',
    'monkey',
    'football',
    'login',
    'master',
    'secret',
    'sunshine',
    'princess',
  ];

  for (final word in commonWords) {
    trie.insert(word);
    hash.insert(word);
  }

  final trieChecker = PasswordChecker(trie.containsCommonWord);
  final hashChecker = PasswordChecker(hash.containsCommonWord);

  const totalPasswords = 1000000;
  final random = Random(42);

  const characters =
      'abcdefghijklmnopqrstuvwxyz'
      'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
      '0123456789'
      '!@#\$%^&*()_+-=';

  final passwords = List.generate(totalPasswords, (index) {
    final length = 8 + random.nextInt(25);

    final password = List.generate(
      length,
          (_) => characters[random.nextInt(characters.length)],
    ).join();

    if (index % 10 == 0) {
      return '${password}password';
    }

    return password;
  });

  final trieResults = <String, int>{};
  final hashResults = <String, int>{};

  for (final password in passwords.take(1000)) {
    trieChecker.check(password);
    hashChecker.check(password);
    trie.containsCommonWord(password);
    hash.containsCommonWord(password);
  }

  final trieAnalysisTimer = Stopwatch()..start();

  for (final password in passwords) {
    final report = trieChecker.check(password);

    trieResults[report.label] =
        (trieResults[report.label] ?? 0) + 1;
  }

  trieAnalysisTimer.stop();

  final hashAnalysisTimer = Stopwatch()..start();

  for (final password in passwords) {
    final report = hashChecker.check(password);

    hashResults[report.label] =
        (hashResults[report.label] ?? 0) + 1;
  }

  hashAnalysisTimer.stop();

  final trieLookupTimer = Stopwatch()..start();

  for (final password in passwords) {
    trie.containsCommonWord(password);
  }

  trieLookupTimer.stop();

  final hashLookupTimer = Stopwatch()..start();

  for (final password in passwords) {
    hash.containsCommonWord(password);
  }

  hashLookupTimer.stop();

  int mismatches = 0;

  for (final password in passwords) {
    final trieReport = trieChecker.check(password);
    final hashReport = hashChecker.check(password);

    if (trieReport.score != hashReport.score ||
        trieReport.label != hashReport.label) {
      mismatches++;
    }
  }

  void printTimer(String name, Stopwatch timer) {
    print('$name:');
    print('  Milliseconds: ${timer.elapsedMilliseconds} ms');
    print('  Microseconds: ${timer.elapsedMicroseconds} µs');
    print(
      '  Average: '
          '${timer.elapsedMicroseconds / totalPasswords} µs/password',
    );
  }

  print('\n========== PASSWORD BENCHMARK ==========');

  print('Total passwords: $totalPasswords');
  print('Dictionary words: ${commonWords.length}');

  print('\n========== FULL PASSWORD ANALYSIS ==========');

  printTimer('TRIE', trieAnalysisTimer);
  printTimer('HASH DICTIONARY', hashAnalysisTimer);

  print('\n========== DICTIONARY LOOKUP ONLY ==========');

  printTimer('TRIE LOOKUP', trieLookupTimer);
  printTimer('HASH LOOKUP', hashLookupTimer);

  print('\n========== STRENGTH DISTRIBUTION ==========');

  for (final label in [
    'Very Weak',
    'Weak',
    'Fair',
    'Strong',
    'Very Strong',
  ]) {
    print(
      '$label: Trie ${trieResults[label] ?? 0} | '
          'Hash ${hashResults[label] ?? 0}',
    );
  }

  print('\n========== CORRECTNESS ==========');

  print('Classification mismatches: $mismatches');

  print('\n========== PERFORMANCE COMPARISON ==========');

  final trieTime = trieAnalysisTimer.elapsedMicroseconds;
  final hashTime = hashAnalysisTimer.elapsedMicroseconds;

  if (trieTime < hashTime) {
    print(
      'Trie analysis is '
          '${(hashTime / trieTime).toStringAsFixed(2)}x faster.',
    );
  } else if (hashTime < trieTime) {
    print(
      'Hash analysis is '
          '${(trieTime / hashTime).toStringAsFixed(2)}x faster.',
    );
  } else {
    print('Both performed equally.');
  }

  print('========================================');
}
