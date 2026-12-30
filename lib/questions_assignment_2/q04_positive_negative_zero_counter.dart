import 'dart:io';

// void main() {
//   print('How many numbers do you want to check?');
//   int n = int.parse(stdin.readLineSync()!);
//
//   int positive = 0;
//   int negative = 0;
//   int zero = 0;
//
//   print('Enter $n numbers:');
//
//   for (int i = 1; i <= n; i++) {
//     int number = int.parse(stdin.readLineSync()!);
//
//     if (number > 0) {
//       positive++;
//     } else if (number < 0) {
//       negative++;
//     } else {
//       zero++;
//     }
//   }
//
//   print('You Entered $positive positive numbers, $negative negative and $zero zero.');
// }

//=================================
// solution 2

void main() {
  try {
    print('How many numbers do you want to check?');
    int count = int.parse(stdin.readLineSync()!);

    if (count < 1) {
      print('Please enter a positive number.');
      return;
    }

    int positive = 0;
    int negative = 0;
    int zeros = 0;

    print('Enter $count numbers separated by spaces:');
    List<String> inputs = stdin.readLineSync()!.trim().split(' ');

    if (inputs.length != count) {
      print('Please enter exactly $count numbers.');
      return;
    }

    for (int i = 0; i < count; i++) {
      int number = int.parse(inputs[i]);

      number > 0
          ? positive++
          : number < 0
          ? negative++
          : zeros++;
    }

    print(
      'You Entered $positive positive numbers, '
      '$negative negative and $zeros zero.',
    );
  } catch (e) {
    print('Invalid input! Please enter valid integers.');
  }
}
