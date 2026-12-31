import 'package:flutter/material.dart';

import '../analysis/password_checker.dart';
import '../core/trie.dart';

void main() {
  runApp(const PasswordAnalyzerApp());
}

class PasswordAnalyzerApp extends StatelessWidget {
  const PasswordAnalyzerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Password Analyzer',
      theme: ThemeData.dark(),
      home: const PasswordAnalyzerPage(),
    );
  }
}

class PasswordAnalyzerPage extends StatefulWidget {
  const PasswordAnalyzerPage({super.key});

  @override
  State<PasswordAnalyzerPage> createState() =>
      _PasswordAnalyzerPageState();
}

class _PasswordAnalyzerPageState extends State<PasswordAnalyzerPage> {
  final TextEditingController passwordController =
  TextEditingController();

  late final PrefixTree trie;
  late final PasswordChecker checker;

  PasswordReport? report;

  @override
  void initState() {
    super.initState();

    trie = PrefixTree();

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
    }

    checker = PasswordChecker(trie.containsCommonWord);
  }

  void analyzePassword() {
    setState(() {
      report = checker.check(passwordController.text);
    });
  }

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Password Analyzer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Enter password',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                analyzePassword();
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: analyzePassword,
              child: const Text('Analyze Password'),
            ),
            if (report != null) ...[
              const SizedBox(height: 25),
              Text('Score: ${report!.score}/10'),
              Text('Strength: ${report!.label}'),
              const SizedBox(height: 15),
              const Text('Suggestions'),
              ...report!.reasons.map(
                    (reason) => Text('• $reason'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}