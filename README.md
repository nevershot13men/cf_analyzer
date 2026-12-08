# Codeforces Analyzer (`cf_analyzer`)

a CLI that helps collect insights of your (or your friend's 👀) codeforces account

## Workspace Structure

- **`cli/`** – Command-line interface for analyzing Codeforces profiles, contests, and submissions.
- **`codeforces/`** – Core Dart library for fetching and modeling Codeforces data.

## Getting Started

### Prerequisites
- [Dart SDK](https://dart.dev) (3.5+ with Pub Workspaces support)

### Installation & Setup
Clone the repository and resolve workspace dependencies from the root directory:

```bash 
git clone https://github.com/nevershot13men/cf_analyzer
cd cf_analyzer
dart pub get
```

### Usage

```
dart run cli/bin/cf_analyzer.dart <command>
```

#### Commands:
```
  user         Stalk a Codeforces user's rating & rank (defaults to 'tourist' if you're shy)
  submissions  Expose WAs, top tags, and true rating comfort zone
  version      Check which version of this masterpiece you're running
  help         Show this message again (you are here)
```

#### Example:
```
  dart run cli/bin/cf_analyzer.dart user
```
