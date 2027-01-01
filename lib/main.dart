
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
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101010),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFB6C2CF),
          surface: Color(0xFF191919),
        ),
        useMaterial3: true,
      ),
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

class _PasswordAnalyzerPageState
    extends State<PasswordAnalyzerPage> {
  final passwordController = TextEditingController();

  late final PrefixTree trie;
  late final PasswordChecker checker;

  PasswordReport? report;
  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();

    trie = PrefixTree();

    const commonWords = [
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

  void checkPassword() {
    if (passwordController.text.isEmpty) {
      setState(() => report = null);
      return;
    }

    setState(() {
      report = checker.check(passwordController.text);
    });
  }

  Color get strengthColor {
    switch (report?.label.toLowerCase()) {
      case 'very weak':
      case 'weak':
        return const Color(0xFFEF6A6A);
      case 'fair':
        return const Color(0xFFE6B566);
      case 'strong':
        return const Color(0xFF80B99A);
      case 'very strong':
        return const Color(0xFF72C9B0);
      default:
        return Colors.white70;
    }
  }

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        letterSpacing: 1.5,
        color: Color(0xFF888888),
        fontWeight: FontWeight.w600,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 35,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 470),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Icon(
                      Icons.security_outlined,
                      size: 43,
                      color: Color(0xFFB6C2CF),
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Center(
                    child: Text(
                      'Password Analyzer',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.7,
                      ),
                    ),
                  ),

                  const SizedBox(height: 9),

                  const Center(
                    child: Text(
                      'Evaluate your password strength',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white54,
                      ),
                    ),
                  ),

                  const SizedBox(height: 42),

                  sectionTitle('Enter password'),

                  const SizedBox(height: 12),

                  TextField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    onChanged: (_) {
                      if (report != null) {
                        setState(() => report = null);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Your password',
                      hintStyle: const TextStyle(
                        color: Colors.white30,
                        fontSize: 14,
                      ),
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        size: 19,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 19,
                        ),
                      ),
                      filled: true,
                      fillColor: const Color(0xFF191919),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 18,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFF303030),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFF303030),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Color(0xFFB6C2CF),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 17),

                  SizedBox(
                    width: double.infinity,
                    height: 49,
                    child: FilledButton(
                      onPressed: checkPassword,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFB6C2CF),
                        foregroundColor: const Color(0xFF101010),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Check Password',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  if (report != null) ...[
                    const SizedBox(height: 35),

                    sectionTitle('Analysis'),

                    const SizedBox(height: 13),

                    Container(
                      padding: const EdgeInsets.all(21),
                      decoration: BoxDecoration(
                        color: const Color(0xFF191919),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF303030),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                report!.label,
                                style: TextStyle(
                                  color: strengthColor,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${report!.score}/10',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: (report!.score / 10)
                                  .clamp(0.0, 1.0),
                              minHeight: 6,
                              backgroundColor: Colors.white10,
                              valueColor:
                              AlwaysStoppedAnimation<Color>(
                                strengthColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    sectionTitle('Suggestions'),

                    const SizedBox(height: 13),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF191919),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF303030),
                        ),
                      ),
                      child: report!.reasons.isEmpty
                          ? const Text(
                        'No suggestions available.',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 13,
                        ),
                      )
                          : Column(
                        children: report!.reasons.map((reason) {
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: 13,
                            ),
                            child: Row(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 12,
                                  color: Color(0xFFB6C2CF),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    reason,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
