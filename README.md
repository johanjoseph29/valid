# Password Analyzer

A Dart-based password analyzer that detects common passwords using **Trie and HashSet** data structures.

## Features

- Trie-based common-word detection.
- HashSet-based substring detection.
- RockYou dataset integration.
- Performance comparison between Trie and HashSet.
- Testing across different password lengths and match scenarios.

## Benchmark Environment

| Component | Details |
|---|---|
| Language | Dart |
| Dataset | RockYou |
| Dataset entries | 14,344,391 |
| Operating System | Windows |
| RAM | 16 GB |
| Processor | AMD Ryzen 5 5600H |

## Benchmark Results

Tested using approximately 14.3 million entries from the RockYou dataset.

| Metric | HashSet | Trie | Better |
|---|---:|---:|---|
| Dataset Loading | 6.7 s | 30 s | HashSet |
| Early Match | Faster | Slower | HashSet |
| Late Match | Slower | Faster | Trie |
| No Match | Slower | Faster | Trie |

### Results Summary

- HashSet demonstrated faster dataset loading and early-match detection.
- Trie performed better in late-match and no-match scenarios, especially with longer passwords.
- Trie avoids generating every possible substring during detection.

**Conclusion:** HashSet offers faster dataset loading and early-match detection, while Trie provides better substring-search performance in many late-match and no-match scenarios.

*Results are from an initial experimental run and require further validation.*

## Project Structure

```text
lib/
  core/
    trie.dart

bin/
  benchmark_rockyou.dart
  benchmark_comparison.dart
  dataset/
    rockyou.txt
```

## Running the Application

```bash
flutter run
```

## Benchmark Availability

Benchmark scripts and the RockYou dataset are currently used locally and are not included in the GitHub repository.

To reproduce the experiments, the benchmark scripts and a locally available RockYou dataset are required.

## Technologies

- Dart
- Flutter
- Trie
- HashSet
- RockYou Password Dataset