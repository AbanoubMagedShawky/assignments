import 'dart:io';

//
// void main() {
//   print('Enter a number:');
//   int number = int.parse(stdin.readLineSync()!);
//
//   int reversed = 0;
//
//   while (number > 0) {
//     int digit = number % 10;
//
//     reversed = (reversed * 10) + digit;
//
//     number = number ~/ 10;
//   }
//
//   print(reversed);
// }

//=================================
// solution 2

void main() {
  int number = readNumber();

  int reversed = reverseNumber(number);

  print('Reversed number: $reversed');
}

int readNumber() {
  while (true) {
    try {
      stdout.write('Enter a number: ');
      int number = int.parse(stdin.readLineSync()!);

      return number;
    } catch (e) {
      print('Invalid input! Please enter a valid integer.');
    }
  }
}

int reverseNumber(int number) {
  int reversed = 0;

  while (number > 0) {
    int digit = number % 10;

    reversed = (reversed * 10) + digit;

    number = number ~/ 10;
  }

  return reversed;
}
