
import '../core/trie.dart';
import '../analysis/password_checker.dart';

void main() {
  // 1. Create Trie
  PrefixTree dictionary = PrefixTree();

  // 2. Insert common words
  List<String> commonWords = [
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
  ];

  for (String word in commonWords) {
    dictionary.insert(word);
  }

  // 3. Create PasswordChecker
  PasswordChecker checker = PasswordChecker(dictionary);

  // 4. Test passwords
  List<String> passwords = [
    'password123',
    'hello123',
    'Johan123',
    'hiHello341',
    'Johan@2026Secure',
    'X7#mP9!vQ2@z',
    'Abc12345!@#',
    'P@ssword999',
  ];

  // 5. Analyze each password
  for (String password in passwords) {
    PasswordReport report = checker.check(password);

    print('\n================================');
    print('Password: $password');
    print('Score: ${report.score}/10');
    print('Strength: ${report.label}');

    print('\nReasons:');

    for (String reason in report.reasons) {
      print('- $reason');
    }

    print('================================');
  }
}
