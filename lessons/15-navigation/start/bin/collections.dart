// ignore_for_file: avoid_print

// Run with: dart run bin/collections.dart
void main() {
  // List: ordered, can repeat
  final names = ['Cleo', 'Ann', 'Bob', 'Ann'];
  names.add('Dan');
  print(names.length); // 5
  print(names.first); // Cleo

  // Set: no duplicates
  final unique = names.toSet();
  print(unique); // {Cleo, Ann, Bob, Dan}
  print(unique.contains('Bob')); // true

  // Map: key -> value
  final phones = {'Ann': '555-1001', 'Bob': '555-1002'};
  phones['Cleo'] = '555-1003';
  print(phones['Bob']); // 555-1002
  print(phones.keys); // (Ann, Bob, Cleo)

  // map, where, firstWhere, sort
  final shouting = names.map((n) => n.toUpperCase()).toList();
  print(shouting);
  final shortNames = names.where((n) => n.length == 3).toList();
  print(shortNames); // [Ann, Bob, Ann, Dan]
  print(names.firstWhere((n) => n.startsWith('B'))); // Bob
  final sorted = [...unique]..sort();
  print(sorted); // [Ann, Bob, Cleo, Dan]

  // Spread, collection if and collection for
  final showAdmin = true;
  final everyone = [
    ...sorted,
    if (showAdmin) 'Admin',
    for (var i = 1; i <= 2; i++) 'Guest $i',
  ];
  print(everyone); // [Ann, Bob, Cleo, Dan, Admin, Guest 1, Guest 2]
}
