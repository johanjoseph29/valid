# Password Analyzer

A password strength analysis engine built using **Dart and Flutter**, featuring Trie-based dictionary matching and performance optimization.

## Features

- Password strength classification.
- Character diversity and length validation.
- Common dictionary word detection.
- Repeated and sequential pattern detection.
- Feedback explaining password weaknesses.
- Trie-based optimized dictionary matching.

## Algorithm Optimization

Initially, I implemented dictionary matching using a HashSet. However, detecting dictionary words within passwords required generating and checking multiple substrings.

I explored a Trie-based approach to optimize this operation and benchmarked both implementations using 10,000 randomly generated passwords.

### Performance Comparison

| Metric | Trie | HashDictionary |
|---|---:|---:|
| Full Analysis | 24.422 ms | 117.548 ms |
| Dictionary Lookup | 7.889 ms | 98.732 ms |

- **4.81× faster** full password analysis using Trie.
- **12.52× faster** dictionary lookup using Trie.
- Zero classification mismatches.
- Both implementations produced identical strength distributions.

Based on these results, Trie was selected for the final implementation.

## Benchmark Environment

| Component | Configuration |
|---|---|
| OS | Windows |
| Language | Dart |
| IDE | Visual Studio Code |
| Runtime | Dart SDK |
| Test Dataset | 10,000 passwords |
| Dictionary Size | 15 words |
| Random Seed | 42 |
| Timer | Dart Stopwatch |

*Results represent one benchmark run and may vary depending on hardware and system load.*

## Project Structure

```text
password_analyzer/
├── bin/
│   └── benchmark.dart
├── lib/
│   ├── analysis/
│   │   └── password_checker.dart
│   ├── core/
│   │   ├── trie.dart
│   │   └── hash_dictionary.dart
│   └── ui/
│       └── main.dart
├── pubspec.yaml
└── README.md
```

## Technologies

- Dart
- Flutter
- Trie (Prefix Tree)
- HashSet
- Stopwatch

## Getting Started

```bash
git clone <your-repository-url>
cd password_analyzer
flutter pub get
flutter run
```

Run the benchmark:

```bash
dart run bin/benchmark.dart
```

## Future Improvements

- Larger dictionary datasets.
- Advanced password pattern detection.
- Intelligent password suggestions.
- Further performance optimization.