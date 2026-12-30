import 'dart:io';

// void main() {
//   stdout.write('Enter number: ');
//
//   int number = int.parse(stdin.readLineSync()!);
//
//   String reversedNumber = '';
//
//   while (number > 0) {
//     int lastDigit = number % 10;
//
//     reversedNumber += lastDigit.toString();
//
//     number ~/= 10;
//   }
//
//   print(reversedNumber);
// }

//=================================
// solution 2

void main() {
  int number = readNumber();

  String reversed = reverseNumber(number);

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

String reverseNumber(int number) {
  String reversed = '';

  while (number > 0) {
    int digit = number % 10;

    reversed += digit.toString();

    number = number ~/ 10;
  }

  return reversed;
}
