import 'dart:io';

// void main() {
//   print('Enter a number:');
//   int n = int.parse(stdin.readLineSync()!);
//
//   int sum = 0;
//   int oddNumber = 1;
//
//   stdout.write('The odd numbers are: ');
//
//   for (int i = 1; i <= n; i++) {
//     stdout.write('$oddNumber ');
//
//     sum += oddNumber;
//     oddNumber += 2;
//   }
//
//   print('');
//   print('The Sum of odd Natural Numbers up to $n terms: $sum');
// }

//=================================
// solution 2

// void main() {
//   stdout.write('Enter a number: ');
//
//   int? n = int.tryParse(stdin.readLineSync() ?? '');
//
//   if (n == null || n < 1) {
//     print('Invalid input! Please enter a positive integer.');
//     return;
//   }
//
//   int sum = calculateOddNumbers(n);
//
//   print('The Sum of odd Natural Numbers up to $n terms: $sum');
// }
//
// int calculateOddNumbers(int n) {
//   int sum = 0;
//
//   stdout.write('The odd numbers are: ');
//
//   for (int i = 1; i <= n; i++) {
//     int oddNumber = (2 * i) - 1;
//
//     stdout.write('$oddNumber ');
//     sum += oddNumber;
//   }
//
//   print('');
//
//   return sum;
// }

//=================================
// solution 3

void main() {
  stdout.write('Enter a number: ');

  try {
    int number = int.parse(stdin.readLineSync()!);

    if (number < 1) {
      print('Invalid input! Please enter a positive integer.');
      return;
    }

    stdout.write('The odd numbers are : ');

    for (int i = 0; i < number; i++) {
      stdout.write('${2 * i + 1} ');
    }

    int sum = calculateSum(number);

    print('\nThe Sum of Odd Natural Numbers up to $number terms: $sum');
  } catch (e) {
    print('Invalid input! Please enter a positive integer.');
  }
}

int calculateSum(int number) {
  int sum = 0;

  for (int i = 0; i < number; i++) {
    sum += 2 * i + 1;
  }

  return sum;
}
