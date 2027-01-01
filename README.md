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

## Benchmark Methodology

The Trie and HashSet implementations were evaluated using the RockYou password dataset containing **14,344,391 non-empty entries**.

### Test Configuration

- **Maximum dictionary word length:** 285 characters
- **Password lengths:** 10, 50, 100, 500, 1,000 and 5,000 characters
- **Data structures:** Trie and HashSet
- **Matching:** Case-sensitive substring detection

### Test Scenarios

| Scenario | Description |
|---|---|
| Early Match | Common word placed at the beginning of the input |
| Late Match | Common word placed at the end of the input |
| No Match | Input contains only characters absent from the dataset |

The snowman character (`☃`) was used as filler to create inputs without dictionary matches.

## Benchmark Results

### Dataset Loading

| Data Structure | Loading Time |
|---|---:|
| HashSet | 6.7 seconds |
| Trie | 30 seconds |

### Lookup Performance

| Scenario | Better Performer |
|---|---|
| Early Match | HashSet |
| Late Match | Trie |
| No Match | Trie |

In the initial benchmark, Trie was approximately 898× faster for late matches and 1,094× faster for no-match detection with 5,000-character inputs.

### Results Summary

- HashSet offers faster dataset loading.
- HashSet performs well when a match is found immediately.
- Trie avoids generating and hashing every possible substring.
- Trie can terminate a search path as soon as a character is not present.
- Trie performed particularly well in the tested late-match and no-match scenarios.

**Conclusion:** HashSet is effective for fast loading and early matches, while Trie can provide better substring-search performance for late matches and inputs without dictionary words.

*Results are from an initial experimental run. Further testing with equal search constraints, repeated runs and larger workloads is required for a definitive comparison.*

## Project Structure

```text
lib/
  core/
    trie.dart

bin/
  benchmark_rockyou.dart
  benchmark_comparison.dart
  load_rockyou.dart

dataset/
  rockyou.txt  # Local dataset, not committed
```

## Running the Application

```bash
flutter run
```

## Running the Benchmark

```bash
dart run bin/benchmark_comparison.dart
```

The benchmark scripts require a locally available RockYou dataset. The dataset is excluded from the GitHub repository due to its size.

## Technologies

- Dart
- Flutter
- Trie
- HashSet
- RockYou Password Dataset