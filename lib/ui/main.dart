import 'package:flutter/material.dart';

import '../analysis/password_checker.dart';
import '../core/trie.dart';

void main() => runApp(const TrieTestApp());

class TrieTestApp extends StatelessWidget {
  const TrieTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trie Password Checker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const TrieTestPage(),
    );
  }
}

class TrieTestPage extends StatefulWidget {
  const TrieTestPage({super.key});

  @override
  State<TrieTestPage> createState() => _TrieTestPageState();
}

class _TrieTestPageState extends State<TrieTestPage> {
  PrefixTree _tree = PrefixTree();

  final List<String> _words = [];

  final TextEditingController _input = TextEditingController();

  String _result = 'Insert common words, then test a password.';

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  String get _text => _input.text.trim();

  void _insert() {
    final word = _text;

    if (word.isEmpty) {
      setState(() => _result = 'Enter a word first.');
      return;
    }

    setState(() {
      if (_words.contains(word)) {
        _result = '"$word" already exists.';
      } else {
        _tree.insert(word);
        _words.add(word);
        _result = 'Inserted "$word".';
      }
      _input.clear();
    });
  }

  void _check() {
    final input = _text;

    if (input.isEmpty) {
      setState(() => _result = 'Enter a password to check.');
      return;
    }

    final report = PasswordChecker(_tree).check(input);

    setState(() {
      final reasons = report.reasons.isEmpty
          ? 'No weaknesses found.'
          : report.reasons.map((r) => '- $r').join('\n');

      _result = 'Strength: ${report.label} (${report.score}/6)\n$reasons';
    });
  }

  void _clearAll() {
    setState(() {
      _tree = PrefixTree();
      _words.clear();
      _input.clear();
      _result = 'Trie cleared.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trie Password Checker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _input,
              decoration: const InputDecoration(
                labelText: 'Word or password',
                hintText: 'Example: mypassword123',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _check(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: _insert,
                    child: const Text('Insert Word'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _check,
                    child: const Text('Check Password'),
                  ),
                ),
                IconButton(
                  onPressed: _clearAll,
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Clear all',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  _result,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Common words (${_words.length})',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _words.isEmpty
                  ? const Center(
                child: Text('No common words inserted yet.'),
              )
                  : ListView.builder(
                itemCount: _words.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    dense: true,
                    leading: const Icon(Icons.text_fields),
                    title: Text(_words[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}