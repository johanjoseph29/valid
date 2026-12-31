
import 'package:flutter/material.dart';

import '../core/trie.dart';
import '../analysis/password_checker.dart';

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
        scaffoldBackgroundColor: const Color(0xFF0D1117),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF58A6FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const PasswordAnalyzerScreen(),
    );
  }
}

class PasswordAnalyzerScreen extends StatefulWidget {
  const PasswordAnalyzerScreen({super.key});

  @override
  State<PasswordAnalyzerScreen> createState() =>
      _PasswordAnalyzerScreenState();
}

class _PasswordAnalyzerScreenState
    extends State<PasswordAnalyzerScreen> {
  final TextEditingController passwordController =
  TextEditingController();

  late final PasswordChecker checker;

  PasswordReport? report;

  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();

    PrefixTree dictionary = PrefixTree();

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
      'login',
      'master',
      'secret',
      'sunshine',
      'princess',
    ];

    for (String word in commonWords) {
      dictionary.insert(word);
    }

    checker = PasswordChecker(dictionary);
  }

  void analyzePassword() {
    String password = passwordController.text;

    if (password.isEmpty) {
      setState(() {
        report = null;
      });
      return;
    }

    setState(() {
      report = checker.check(password);
    });
  }

  Color getStrengthColor(String label) {
    switch (label) {
      case 'Very Weak':
        return const Color(0xFFFF4D4D);
      case 'Weak':
        return const Color(0xFFFF944D);
      case 'Fair':
        return const Color(0xFFFFC857);
      case 'Strong':
        return const Color(0xFF58A6FF);
      case 'Very Strong':
        return const Color(0xFF3FB950);
      default:
        return Colors.grey;
    }
  }

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color strengthColor = report == null
        ? Colors.grey
        : getStrengthColor(report!.label);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        title: const Text(
          'Password Analyzer',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 19,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 25),

                  const Icon(
                    Icons.lock_outline_rounded,
                    size: 65,
                    color: Color(0xFF58A6FF),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Check Your Password',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Analyze your password strength and identify potential weaknesses.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade400,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    'Enter Password',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    onChanged: (value) {
                      setState(() {
                        report = null;
                      });
                    },
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      hintStyle: TextStyle(
                        color: Colors.grey.shade600,
                      ),
                      filled: true,
                      fillColor: const Color(0xFF161B22),
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: Color(0xFF58A6FF),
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
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFF30363D),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFF30363D),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFF58A6FF),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: analyzePassword,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF238636),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Analyze Password',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  if (report != null) ...[
                    const SizedBox(height: 30),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF161B22),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFF30363D),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Analysis Result',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 25),

                          Center(
                            child: Column(
                              children: [
                                Text(
                                  '${report!.score}/10',
                                  style: TextStyle(
                                    fontSize: 38,
                                    fontWeight: FontWeight.bold,
                                    color: strengthColor,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  report!.label,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: strengthColor,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: report!.score / 10,
                              minHeight: 9,
                              backgroundColor:
                              const Color(0xFF30363D),
                              valueColor:
                              AlwaysStoppedAnimation<Color>(
                                strengthColor,
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          const Text(
                            'Analysis Details',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 15),

                          ...report!.reasons.map(
                                (reason) => Padding(
                              padding:
                              const EdgeInsets.only(bottom: 12),
                              child: Row(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    size: 19,
                                    color: strengthColor,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      reason,
                                      style: TextStyle(
                                        color: Colors.grey.shade300,
                                        fontSize: 13,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 30),

                  Text(
                    'Password Analyzer',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
