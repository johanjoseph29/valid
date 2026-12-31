# Password Analyzer

A password analysis engine built with **Dart and Flutter**, designed to evaluate password strength using multiple validation techniques and Trie-based dictionary matching.

## Overview

The project analyzes passwords based on length, character diversity, repeated patterns, sequential characters, and common dictionary words.

The main focus is on building an efficient password analysis engine and exploring data structures to optimize dictionary word detection.

## Features

- Password strength classification.
- Minimum length validation.
- Uppercase, lowercase, digit, and special character detection.
- Repeated character detection.
- Sequential character detection.
- Common dictionary word detection using Trie.
- Feedback explaining potential password weaknesses.
- Password strength scoring system.

## Technical Implementation

### Trie-Based Dictionary Matching

Initially, common-word detection was implemented using a HashSet.

However, detecting dictionary words inside a password required generating and checking multiple substrings.

To optimize this process, I explored a Trie-based implementation.

After benchmarking both approaches with 10,000 generated passwords, the Trie implementation demonstrated significantly faster execution.

**Benchmark results:**

| Metric | Trie | HashSet |
|---|---:|---:|
| Execution time | 22.562 ms | 109.263 ms |
| Average time/password | 2.2562 µs | 10.9263 µs |

- Approximately **4.84× faster** in the initial benchmark.
- Identical password classifications across both implementations.
- Zero classification mismatches.

Based on these results, Trie was selected for the final implementation.

*Note: Benchmark results are from an initial local test and may vary depending on the environment and dataset.*

## Tech Stack

- **Language:** Dart
- **Framework:** Flutter
- **Data Structure:** Trie
- **Testing:** Custom Dart benchmark

## Project Structure

```text
lib/
├── analysis/
│   └── password_checker.dart
├── core/
│   ├── trie.dart
│   └── hash_dictionary.dart
└── ui/
    └── main.dart

bin/
└── benchmark.dart
```

The HashDictionary implementation is retained for benchmarking and comparison; Trie is used by the final analyzer.

## Getting Started

Clone the repository:

```bash
git clone <your-repository-url>
```

Navigate to the project:

```bash
cd password_analyzer
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

Run the benchmark:

```bash
dart run bin/benchmark.dart
```

## Future Improvements

- Improve password strength estimation.
- Expand dictionary word coverage.
- Add stronger password suggestion functionality.
- Improve Unicode and pattern detection.
- Perform more extensive performance benchmarking.

## Author

**Johan Joseph**


[GitHub](https://github.com/johanjoseph29) 