
import 'dart:io';

import '../lib/core/trie.dart';

Future<void> main(List<String> args) async {
  if (args.isEmpty ||
      !['trie', 'hash'].contains(args[0].toLowerCase())) {
    print('Usage: dart run bin/benchmark_rockyou.dart trie');
    print('   or: dart run bin/benchmark_rockyou.dart hash');
    return;
  }

  final mode = args[0].toLowerCase();
  final file = File('bin/dataset/rockyou.txt');

  if (!await file.exists()) {
    print('RockYou dataset not found!');
    return;
  }

  print('========== $mode BENCHMARK ==========');

  // Read dataset
  final contents = await file.readAsBytes();
  final decoded = String.fromCharCodes(contents);

  // Create selected data structure
  final trie = mode == 'trie' ? PrefixTree() : null;
  final hashSet = mode == 'hash' ? <String>{} : null;

  int count = 0;

  print('Loading dataset...');

  final loadWatch = Stopwatch()..start();

  for (final password in decoded.split('\n')) {
    final cleaned = password.replaceAll('\r', '');

    if (cleaned.isEmpty) continue;

    if (trie != null) {
      trie.insert(cleaned);
    } else {
      hashSet!.add(cleaned);
    }

    count++;
  }

  loadWatch.stop();

  print('\n========== LOADING RESULTS ==========');
  print('Dataset entries: $count');
  print('Loading time: ${loadWatch.elapsedMilliseconds} ms');

  // Same test passwords for both structures
  final testPasswords = [
    '123456',
    'password',
    'qwerty',
    'johan123',
    'thisIsAUniquePassword987!',
    'admin',
    'welcome',
    'letmein',
    'football',
    'dragon',
  ];

  const iterations = 100000;

  // Warm-up
  for (int i = 0; i < 1000; i++) {
    final password = testPasswords[i % testPasswords.length];

    if (trie != null) {
      trie.search(password);
    } else {
      hashSet!.contains(password);
    }
  }

  // Lookup benchmark
  int found = 0;

  final lookupWatch = Stopwatch()..start();

  for (int i = 0; i < iterations; i++) {
    final password = testPasswords[i % testPasswords.length];

    final exists = trie != null
        ? trie.search(password)
        : hashSet!.contains(password);

    if (exists) found++;
  }

  lookupWatch.stop();

  print('\n========== LOOKUP RESULTS ==========');
  print('Total lookups: $iterations');
  print('Found: $found');
  print('Not found: ${iterations - found}');
  print('Total time: ${lookupWatch.elapsedMicroseconds} µs');

  print(
    'Average lookup: '
        '${lookupWatch.elapsedMicroseconds / iterations} µs',
  );
}
