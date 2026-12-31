
class HashDictionary {
  final Set<String> _words = {};

  int get wordCount => _words.length;

  void insert(String word) => _words.add(word);

  bool contains(String word) => _words.contains(word);

  bool containsCommonWord(String password) {
    for (int i = 0; i < password.length; i++) {
      for (int j = i + 1; j <= password.length; j++) {
        if (_words.contains(password.substring(i, j))) {
          return true;
        }
      }
    }

    return false;
  }
}
