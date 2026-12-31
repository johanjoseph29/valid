
import '../core/trie.dart';

class PasswordReport {
  final int score;
  final String label;
  final List<String> reasons;

  PasswordReport({
    required this.score,
    required this.label,
    required this.reasons,
  });
}

class PasswordChecker {
  final PrefixTree dictionary;

  PasswordChecker(this.dictionary);

  static const int minLength = 12;

  PasswordReport check(String password) {
    int score = 0;
    List<String> reasons = [];

    if (password.isEmpty) {
      return PasswordReport(
        score: 0,
        label: 'Very Weak',
        reasons: ['Password cannot be empty.'],
      );
    }

    if (password.length >= minLength) {
      score += 2;
    } else {
      reasons.add('Use at least $minLength characters.');
    }

    if (password.length >= 16) {
      score++;
    }

    bool hasLowercase = RegExp(r'[a-z]').hasMatch(password);
    bool hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    bool hasDigit = RegExp(r'[0-9]').hasMatch(password);
    bool hasSymbol = RegExp(r'[^a-zA-Z0-9]').hasMatch(password);

    if (hasLowercase) {
      score++;
    } else {
      reasons.add('Add lowercase letters.');
    }

    if (hasUppercase) {
      score++;
    } else {
      reasons.add('Add uppercase letters.');
    }

    if (hasDigit) {
      score++;
    } else {
      reasons.add('Add numbers.');
    }

    if (hasSymbol) {
      score++;
    } else {
      reasons.add('Add special characters.');
    }

    if (!dictionary.containsCommonWord(password.toLowerCase())) {
      score += 2;
    } else {
      reasons.add('Avoid common dictionary words.');
    }

    if (!_hasRepeatedCharacters(password)) {
      score++;
    } else {
      reasons.add('Avoid repeated consecutive characters.');
    }

    if (!_hasSequentialCharacters(password)) {
      score++;
    } else {
      reasons.add('Avoid sequential characters.');
    }

    score = score.clamp(0, 10);

    String label;

    if (score <= 2) {
      label = 'Very Weak';
    } else if (score <= 4) {
      label = 'Weak';
    } else if (score <= 6) {
      label = 'Fair';
    } else if (score <= 8) {
      label = 'Strong';
    } else {
      label = 'Very Strong';
    }

    if (reasons.isEmpty) {
      reasons.add('Password satisfies all implemented checks.');
    }

    return PasswordReport(
      score: score,
      label: label,
      reasons: reasons,
    );
  }

  bool _hasRepeatedCharacters(String password) {
    return RegExp(r'(.)\1\1').hasMatch(password);
  }

  bool _hasSequentialCharacters(String password) {
    String value = password.toLowerCase();

    for (int i = 0; i <= value.length - 3; i++) {
      int first = value.codeUnitAt(i);
      int second = value.codeUnitAt(i + 1);
      int third = value.codeUnitAt(i + 2);

      bool ascending =
          second == first + 1 && third == second + 1;

      bool descending =
          second == first - 1 && third == second - 1;

      if (ascending || descending) {
        return true;
      }
    }

    return false;
  }
}
