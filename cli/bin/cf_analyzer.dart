import 'dart:io';
import "dart:convert";

import 'package:http/http.dart' as http;
import 'package:codeforces/codeforces.dart';

const version = '1.0.0';

Future<void> main(List<String> arguments) async {
  if (arguments.isEmpty || arguments.first == "help") {
    printUsage();
  } else if (arguments.first == 'version') {
    print('cf_analyzer version $version');
  } else if (arguments.first == 'user') {
    await fetchCFUser();
  } else if (arguments.first == 'submissions') {
    await fetchCFsubmissions();
  }
}

void printUsage() {
  print('''

=== cf_analyzer v$version ===

Because opening a browser to check your rating takes too much time.

Usage: dart run cli/bin/cf_analyzer.dart <command>

Commands:
  user         Stalk a Codeforces user's rating & rank (defaults to 'tourist' if you're shy)
  submissions  Expose WAs, top tags, and true rating comfort zone
  version      Check which version of this masterpiece you're running
  help         Show this message again (you are here)

Example:
  dart run cli/bin/cf_analyzer.dart user
''');
}

Future<void> fetchCFUser() async {
  stdout.write("Handle: ");
  final input = stdin.readLineSync()?.trim();
  final username = (input == null || input.isEmpty) ? 'tourist' : input;
  final userURL = Uri.https('codeforces.com', '/api/user.info', {
    'handles': username,
  });
  try {
    final response = await http.get(
      userURL,
      headers: {"Accept": "application/json"},
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final CFUser user = CFUser.fromJson(data["result"][0]);
      print('Success! Status: 200');
      print(user);
    } else {
      print('Request fialed with status: ${response.statusCode}');
    }
  } catch (e) {
    print('Network or parsing error: $e'); 
  }
}

Future<void> fetchCFsubmissions() async {
  stdout.write("Handle: ");
  final input = stdin.readLineSync()?.trim();
  final username = (input == null || input.isEmpty) ? 'tourist' : input;
  final userSubmissionsURL = Uri.https(
    'codeforces.com',
    '/api/user.status',
    {'handle': username},
  );
  try {
    final response = await http.get(
      userSubmissionsURL,
      headers : {'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> rawList = data["result"] ?? [];
      final List<CFsubmission> submissionList = rawList.map((submission) => CFsubmission.fromJson(submission)).toList();
      print("Success! Status: 200");
      if (submissionList.isNotEmpty) {
        final List<CFsubmission> acceptedSubmissions = submissionList.where((submission) => submission.verdict == "OK").toList();
        final double acceptedPercent = ((acceptedSubmissions.length)/(submissionList.length)) * 100;
        final Map<String, CFsubmission> uniqueAcceptedMap = {for (var s in acceptedSubmissions) s.id : s};
        final List<CFsubmission> uniqueAcceptedSubmissions = uniqueAcceptedMap.values.toList();
        print("Total Submissions: ${submissionList.length}");
        print("Accepted Submissions: ${acceptedSubmissions.length}");
        print("Percent accepted: $acceptedPercent");
        print("Total solved problems: ${uniqueAcceptedMap.length}");
        print(uniqueAcceptedSubmissions.map((s) => s.name).toList());
        Map<String, int> tagWiseSolved = {};
        uniqueAcceptedSubmissions.expand((s) => s.tags ?? <String>[]).forEach((t) => tagWiseSolved[t] = (tagWiseSolved[t] ?? 0) + 1);
        final sortedEntries = tagWiseSolved.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
        print("Top 3 strongest tags");
        sortedEntries.take(3).forEach((e) => print("${e.key}: ${e.value}"));
        final ratedProblems = uniqueAcceptedSubmissions.where((s) => s.rating != null);
        final avgRating = ratedProblems.isEmpty
          ? 0
          : ratedProblems.fold<int>(0, (sum, s) => sum + s.rating!)/ratedProblems.length;
        print("Average solved problem rating: $avgRating");
      } else {
        print("User has no submissions");
      }
    }
  } catch (e) {
    print("Network or parsing error: $e");
  }
}
