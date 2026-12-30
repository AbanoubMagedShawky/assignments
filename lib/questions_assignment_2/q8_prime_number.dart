import 'dart:io';

// void main() {
//   print('Enter number:');
//   int number = int.parse(stdin.readLineSync()!);
//
//   if (number <= 1) {
//     print('No');
//     return;
//   }
//
//   for (int i = 2; i<number; i++) {
//     if (number % i == 0) {
//       print('No');
//       return;
//     }
//   }
//
//   print('Yes');
// }

//=================================
// solution 2

void main() {
  int number = readNumber();

  print(isPrime(number) ? 'yes' : 'no');
}

int readNumber() {
  while (true) {
    try {
      print('Enter an integer:');
      return int.parse(stdin.readLineSync()!);
    } catch (e) {
      print('Invalid input! Please enter a valid integer.');
    }
  }
}

//Used the 6k ± 1 rule
bool isPrime(int number) {
  if (number < 2) return false;

  if (number < 4) return true;

  if (number % 2 == 0 || number % 3 == 0) {
    return false;
  }

  for (int i = 5; i * i <= number; i += 6) {
    if (number % i == 0 || number % (i + 2) == 0) {
      return false;
    }
  }

  return true;
}
