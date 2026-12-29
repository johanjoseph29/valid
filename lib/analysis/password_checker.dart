import '../core/trie.dart';

class PasswordReport {
  final int score;
  final String label;
  final List<String> reasons;

  PasswordReport(this.score, this.label, this.reasons);
}

class PasswordChecker {
  final PrefixTree dictionary;

  // Shortest partial word that counts as a weakness.
  static const int minPartLength = 4;

  PasswordChecker(this.dictionary);

  PasswordReport check(String password) {
    if (password.isEmpty) {
      return PasswordReport(0, 'Very weak', ['Password is empty.']);
    }

    int score = 0;
    List<String> reasons = [];

    // The trie is case-sensitive and words are stored in lowercase.
    final lower = password.toLowerCase();
    final isWholeWord = dictionary.search(lower);

    if (password.length < 8) {
      reasons.add('Shorter than 8 characters.');
    } else {
      score++;
    }
    if (password.length >= 12) {
      score++;
    } else {
      reasons.add('Use at least 12 characters.');
    }

    bool hasLower = false;
    bool hasUpper = false;
    bool hasDigit = false;
    bool hasSymbol = false;
    for (int i = 0; i < password.length; i++) {
      int c = password.codeUnitAt(i);
      if (c >= 97 && c <= 122) {
        hasLower = true;
      } else if (c >= 65 && c <= 90) {
        hasUpper = true;
      } else if (c >= 48 && c <= 57) {
        hasDigit = true;
      } else {
        hasSymbol = true;
      }
    }

    if (hasLower) {
      score++;
    } else {
      reasons.add('No lowercase letters.');
    }
    if (hasUpper) {
      score++;
    } else {
      reasons.add('No uppercase letters.');
    }
    if (hasDigit) {
      score++;
    } else {
      reasons.add('No digits.');
    }
    if (hasSymbol) {
      score++;
    } else {
      reasons.add('No symbols.');
    }

    // Common-word penalties: the whole password, a word inside it, or part of a word.
    if (isWholeWord) {
      score -= 2;
      reasons.add('This is a common password.');
    } else if (dictionary.containsCommonWord(lower)) {
      score -= 2;
      reasons.add('Contains a common word.');
    } else if (_containsPartOfWord(lower)) {
      score -= 1;
      reasons.add('Contains part of a common word.');
    }

    bool hasRepeat = false;
    bool hasSequence = false;

    for (int i = 0; i + 2 < password.length; i++) {
      int a = password.codeUnitAt(i);
      int b = password.codeUnitAt(i + 1);
      int c = password.codeUnitAt(i + 2);

      if (a == b && b == c) {
        hasRepeat = true;
      }
      if ((b == a + 1 && c == b + 1) || (b == a - 1 && c == b - 1)) {
        hasSequence = true;
      }
    }

    if (hasRepeat) {
      score--;
      reasons.add('Repeats the same character three times in a row.');
    }
    if (hasSequence) {
      score--;
      reasons.add('Contains three characters in order, like abc or 123.');
    }

    if (score < 0) score = 0;

    String label;
    if (score <= 1) {
      label = 'Very weak';
    } else if (score <= 3) {
      label = 'Weak';
    } else if (score == 4) {
      label = 'Fair';
    } else if (score == 5) {
      label = 'Strong';
    } else {
      label = 'Very strong';
    }

    return PasswordReport(score, label, reasons);
  }

  /// True if some piece of [text] (at least [minPartLength] characters)
  /// is the beginning of a stored word. For example, "passw" matches "password".
  bool _containsPartOfWord(String text) {
    for (int i = 0; i + minPartLength <= text.length; i++) {
      for (int j = i + minPartLength; j <= text.length; j++) {
        if (dictionary.startsWith(text.substring(i, j))) {
          return true;
        }
      }
    }
    return false;
  }
}