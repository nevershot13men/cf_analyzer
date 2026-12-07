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
  }
}

void printUsage() {
  print('''

=== cf_analyzer v$version ===

Because opening a browser to check your rating takes too much time.

Usage: dart run cli/bin/cf_analyzer.dart <command>

Commands:
  user      Stalk a Codeforces user's rating & rank (defaults to 'tourist' if you're shy)
  version   Check which version of this masterpiece you're running
  help      Show this message again (you are here)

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
