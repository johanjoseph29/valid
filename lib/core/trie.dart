class TrieNode {
  // Key: a character's code number. Value: the next node.
  // Only characters that appear in a word get an entry.
  Map<int, TrieNode> children = {};
  bool eof = false;
}

class PrefixTree {
  final TrieNode root = TrieNode();

  void insert(String word) {
    TrieNode cur = root;
    for (int i = 0; i < word.length; i++) {
      int code = word.codeUnitAt(i);
      if (cur.children[code] == null) {
        cur.children[code] = TrieNode();
      }
      cur = cur.children[code]!;
    }
    cur.eof = true;
  }

  bool search(String word) {
    TrieNode cur = root;
    for (int i = 0; i < word.length; i++) {
      int code = word.codeUnitAt(i);
      if (cur.children[code] == null) {
        return false;
      }
      cur = cur.children[code]!;
    }
    return cur.eof;
  }

  bool startsWith(String prefix) {
    TrieNode cur = root;
    for (int i = 0; i < prefix.length; i++) {
      int code = prefix.codeUnitAt(i);
      if (cur.children[code] == null) {
        return false;
      }
      cur = cur.children[code]!;
    }
    return true;
  }
}
