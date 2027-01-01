
import 'dart:io';

import '../lib/core/trie.dart';

Future<void> main(List<String> args) async {
  final mode = args.isNotEmpty ? args[0] : 'hash';

  if (mode != 'hash' && mode != 'trie') {
    print('Invalid mode. Use hash or trie.');
    exit(1);
  }

  final file = File('bin/dataset/rockyou.txt');

  if (!await file.exists()) {
    print('RockYou dataset not found!');
    exit(1);
  }

  print('Loading RockYou into $mode...');

  final contents = await file.readAsBytes();
  final decoded = String.fromCharCodes(contents);

  final trie = mode == 'trie' ? PrefixTree() : null;
  final hashSet = mode == 'hash' ? <String>{} : null;

  int count = 0;
  int maxWordLength = 0;

  final loadWatch = Stopwatch()..start();

  for (final password in decoded.split('\n')) {
    final cleaned = password.replaceAll('\r', '');

    if (cleaned.isEmpty) continue;

    if (trie != null) {
      trie.insert(cleaned);
    } else {
      hashSet!.add(cleaned);
    }

    if (cleaned.length > maxWordLength) {
      maxWordLength = cleaned.length;
    }

    count++;
  }

  loadWatch.stop();

  print('\n========== LOADING RESULTS ==========');
  print('Dataset entries: $count');
  print('Maximum word length: $maxWordLength');
  print('Loading time: ${loadWatch.elapsedMilliseconds} ms');

  final lengths = [10, 50, 100, 500, 1000, 5000];

  for (final length in lengths) {
    print('\n================================');
    print('PASSWORD LENGTH: $length');
    print('================================');

    const fillerCharacter = '☃';

    final filler = fillerCharacter * length;

    final earlyMatch = 'password' + filler.substring(0, length - 8);
    final lateMatch = filler.substring(0, length - 8) + 'password';
    final noMatch = filler;

    final tests = {
      'EARLY MATCH': earlyMatch,
      'LATE MATCH': lateMatch,
      'NO MATCH': noMatch,
    };

    final iterations = length <= 10
        ? 1000
        : length <= 50
        ? 500
        : length <= 100
        ? 100
        : length <= 500
        ? 10
        : length <= 1000
        ? 3
        : 1;

    for (final entry in tests.entries) {
      final password = entry.value;

      // Warm-up
      for (int i = 0; i < 5; i++) {
        if (trie != null) {
          trie.containsCommonWord(password);
        } else {
          hashContainsSubstring(
            password,
            hashSet!,
            maxWordLength,
          );
        }
      }

      int found = 0;

      final watch = Stopwatch()..start();

      for (int i = 0; i < iterations; i++) {
        final exists = trie != null
            ? trie.containsCommonWord(password)
            : hashContainsSubstring(
          password,
          hashSet!,
          maxWordLength,
        );

        if (exists) found++;
      }

      watch.stop();

      print('\n${entry.key}');
      print('Iterations: $iterations');
      print('Found: $found');
      print('Not found: ${iterations - found}');
      print('Total time: ${watch.elapsedMicroseconds} µs');
      print(
        'Average: '
            '${watch.elapsedMicroseconds / iterations} µs',
      );
    }
  }
}

// Optimized HashSet substring matching
bool hashContainsSubstring(
    String password,
    Set<String> hashSet,
    int maxWordLength,
    ) {
  for (int i = 0; i < password.length; i++) {
    final remaining = password.length - i;
    final limit = remaining < maxWordLength
        ? remaining
        : maxWordLength;

    for (int length = 1; length <= limit; length++) {
      final substring = password.substring(i, i + length);

      if (hashSet.contains(substring)) {
        return true;
      }
    }
  }

  return false;
}
