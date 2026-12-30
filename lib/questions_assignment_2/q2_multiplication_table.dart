import 'dart:io';

// void main() {
//   print('Enter a number:');
//   int number = int.parse(stdin.readLineSync()!);
//
//   for (int i = 1; i <= 10; i++) {
//     print('$number x $i = ${number * i}');
//   }
// }

//=================================
// solution 2

void main() {
  stdout.write('Enter a number: ');

  int? number = int.tryParse(stdin.readLineSync()!);

  if (number == null) {
    print('Invalid input! Please enter a valid integer.');
    return;
  }

  printMultiplicationTable(number);
}

void printMultiplicationTable(int number) {
  for (int i = 1; i <= 10; i++) {
    print('$number x $i = ${number * i}');
  }
}
