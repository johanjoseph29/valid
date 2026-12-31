# Password Analyzer

A password analysis engine built using **Dart and Flutter**, designed to evaluate password strength through multiple validation techniques and efficient Trie-based dictionary matching.

## Overview

The Password Analyzer evaluates passwords based on length, character diversity, repeated patterns, sequential characters, and common dictionary words.

The project focuses on implementing an efficient password analysis engine while exploring data structures and performance optimization.

## Features

- Password strength classification.
- Minimum password length validation.
- Uppercase and lowercase character detection.
- Digit and special character detection.
- Repeated character detection.
- Sequential character detection.
- Common dictionary word detection using Trie.
- Password strength scoring system.
- Feedback explaining potential password weaknesses.

## Technical Implementation

### Trie-Based Dictionary Matching

Initially, common-word detection was implemented using a HashSet.

However, detecting dictionary words within a password required generating and checking multiple substrings.

To optimize this process, I explored a Trie-based implementation.

Both approaches were benchmarked using 10,000 generated passwords.

**Initial Benchmark Results**

| Metric | HashSet | Trie |
|---|---:|---:|
| Execution time | 109.263 ms | 22.562 ms |
| Average time/password | 10.9263 µs | 2.2562 µs |

**Results:**
- Trie achieved approximately 4.84× faster execution.
- Both implementations produced identical password classifications.
- Zero classification mismatches.

Based on these results, Trie was selected for the final password analyzer.

*Note: These are initial local benchmark results. Actual performance may vary depending on the dataset and execution environment.*

## Tech Stack

- **Language:** Dart
- **Framework:** Flutter
- **Data Structure:** Trie
- **Development Tools:** VS Code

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
```

The HashDictionary implementation was used during development and performance comparison. Trie is used for dictionary matching in the final analyzer.

## Getting Started

### Clone the Repository

```bash
git clone <your-repository-url>
```

### Navigate to the Project

```bash
cd password_analyzer
```

### Install Dependencies

```bash
flutter pub get
```

### Run the Application

```bash
flutter run
```

## Future Improvements

- Expand the common-word dictionary.
- Improve password strength estimation.
- Implement stronger password suggestions.
- Improve pattern and Unicode detection.
- Further optimize dictionary matching.

