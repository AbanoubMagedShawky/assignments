import 'dart:io';

// void main() {
// print('Enter a number:');
// int number = int.parse(stdin.readLineSync()!);
//
// int factorial = 1;
//
// for (int i = 1; i <= number; i++) {
// factorial *= i;
// }
//
// print(factorial);
// }

//=================================
// solution 2

void main() {
  int number = readNumber();

  int result = calculateFactorial(number);

  print('Factorial of $number = $result');
}

int readNumber() {
  while (true) {
    print('Enter a non-negative number:');

    try {
      int number = int.parse(stdin.readLineSync()!);

      if (number < 0) {
        print('Factorial is not defined for negative numbers.');
      } else {
        return number;
      }
    } catch (e) {
      print('Invalid input! Please enter a whole number.');
    }
  }
}

int calculateFactorial(int number) {
  int factorial = 1;

  for (int i = 1; i <= number; i++) {
    factorial *= i;
  }

  return factorial;
}
