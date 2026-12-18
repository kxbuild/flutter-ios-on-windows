// ignore_for_file: avoid_print
// Run with: dart run bin/async_basics.dart

/// Pretends to download a quote: the result arrives two seconds later.
Future<String> downloadQuote() {
  return Future.delayed(
    const Duration(seconds: 2),
    () => 'Small steps every day.',
  );
}

/// Pretends to fail, like a request without a network.
Future<String> downloadWithoutNetwork() async {
  await Future.delayed(const Duration(seconds: 1));
  throw Exception('No network');
}

Future<void> main() async {
  // 1. Without await: we only get the Future, not the text.
  print('1. ${downloadQuote()}');

  // 2. With await: main waits here, the rest of the program does not.
  print('2. Downloading...');
  final quote = await downloadQuote();
  print('2. Got: $quote');

  // 3. Errors: catch them like any other exception.
  try {
    await downloadWithoutNetwork();
  } catch (error) {
    print('3. Failed: $error');
  } finally {
    print('3. Done, with or without a quote');
  }
}
