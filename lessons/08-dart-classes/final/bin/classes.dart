// ignore_for_file: avoid_print

// Run with: dart run bin/classes.dart
import 'package:layouts/profile.dart';

void main() {
  // A class and its constructors
  final ada = Profile.sample();
  final bob = Profile(name: 'Bob', bio: 'Just started');
  print('${ada.name}: ${ada.bio}');
  print('${bob.name} has ${bob.posts} posts');

  // Nullable values
  String? nickname = bob.nickname;
  print(nickname); // null
  print(nickname?.length); // null, no crash
  print(nickname ?? 'no nickname'); // fallback value
  print(ada.nickname!.toUpperCase()); // "I promise it's not null"
  print(bob.handle);

  // late: assigned before first use, not at declaration
  late String greeting;
  greeting = 'Hello, ${ada.handle}';
  print(greeting);
}
