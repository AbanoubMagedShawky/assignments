import 'dart:io';

// void main() {
//   print('Enter a number:');
//   int n = int.parse(stdin.readLineSync()!);
//
//   int sum = 0;
//   for (int i = 1; i <= n; i++) {
//     sum = sum + i;
//   }
//
//   print('The Sum of Natural Numbers up to $n terms: $sum');
// }

//=================================
// solution 2

void main() {
  stdout.write('Enter a number: ');

  try {
    int number = int.parse(stdin.readLineSync()!);

    if (number < 1) {
      print('Invalid input! Please enter a positive integer.');
      return;
    }

    int sum = calculateSum(number);

    print('The Sum of Natural Numbers up to $number terms: $sum');
  } catch (e) {
    print('Invalid input! Please enter a positive integer.');
  }
}

int calculateSum(int number) {
  int sum = 0;

  for (int i = 1; i <= number; i++) {
    sum += i;
  }

  return sum;
}
