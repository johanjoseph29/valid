
import 'dart:io';

Future<void> main() async {
  print('\n========== ROCKYOU BENCHMARK ==========');

  await runTest('hash');
  await runTest('trie');

  print('\n========== BOTH TESTS COMPLETED ==========');
}

Future<void> runTest(String mode) async {
  print('\n\n################################');
  print('RUNNING ${mode.toUpperCase()} TEST');
  print('################################');

  final result = await Process.run(
    Platform.resolvedExecutable,
    [
      'run',
      'bin/benchmark_rockyou.dart',
      mode,
    ],
    workingDirectory: Directory.current.path,
    runInShell: true,
  );

  stdout.write(result.stdout);
  stderr.write(result.stderr);

  if (result.exitCode != 0) {
    print('$mode benchmark failed: ${result.exitCode}');
  }
}
