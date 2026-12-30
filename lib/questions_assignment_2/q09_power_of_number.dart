import 'dart:io';

//
// void main() {
//   stdout.write('Enter base:');
//   int base = int.parse(stdin.readLineSync()!);
//
//   stdout.write('Enter exponent:');
//   int exponent = int.parse(stdin.readLineSync()!);
//
//   int result = 1;
//
//   for (int i = 1; i <= exponent; i++) {
//     result *= base;
//   }
//
//   print(result);
// }

void main() {
  int base = readNumber('Enter base: ');
  int exponent = readNumber('Enter exponent: ');

  int result = 1;

  for (int i = 1; i <= exponent; i++) {
    result *= base;
  }

  print(result);
}

int readNumber(String message) {
  while (true) {
    try {
      stdout.write(message);
      return int.parse(stdin.readLineSync()!);
    } catch (e) {
      print('Invalid input! Please enter a valid integer.');
    }
  }
}
