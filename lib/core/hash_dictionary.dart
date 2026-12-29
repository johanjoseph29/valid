
class HashDictionary {
  final Set<String> _words = {};

  int get wordCount => _words.length;

  void insert(String word) => _words.add(word);

  bool contains(String word) => _words.contains(word);
}