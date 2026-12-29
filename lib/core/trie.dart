
class TrieNode {
  final Map<String, TrieNode> children = {};
  bool endOfWord = false;
}

class PrefixTree {
  final TrieNode root = TrieNode();

  void insert(String word) {
    TrieNode curr = root;

    for (final ch in word.runes) {
      final character = String.fromCharCode(ch);

      curr.children.putIfAbsent(
        character,
            () => TrieNode(),
      );

      curr = curr.children[character]!;
    }

    curr.endOfWord = true;
  }

  bool search(String word) {
    TrieNode? curr = root;

    for (final ch in word.runes) {
      final character = String.fromCharCode(ch);

      curr = curr!.children[character];

      if (curr == null) return false;
    }

    return curr!.endOfWord;
  }

  bool startsWith(String prefix) {
    TrieNode? curr = root;

    for (final ch in prefix.runes) {
      final character = String.fromCharCode(ch);

      curr = curr!.children[character];

      if (curr == null) return false;
    }

    return true;
  }

  bool containsCommonWord(String password) {
    final characters = password.runes
        .map((r) => String.fromCharCode(r))
        .toList();

    for (int i = 0; i < characters.length; i++) {
      TrieNode curr = root;

      for (int j = i; j < characters.length; j++) {
        final ch = characters[j];

        if (!curr.children.containsKey(ch)) {
          break;
        }

        curr = curr.children[ch]!;

        if (curr.endOfWord) {
          return true;
        }
      }
    }

    return false;
  }
}
