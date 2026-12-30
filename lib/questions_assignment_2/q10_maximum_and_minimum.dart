import 'dart:io';

// void main() {
//   print('How many numbers?');
//   int count = int.parse(stdin.readLineSync()!);
//
//   if (count <= 0) {
//     print('Please enter a positive count.');
//     return;
//   }
//
//   print('Enter number 1:');
//   int firstNumber = int.parse(stdin.readLineSync()!);
//
//   int max = firstNumber;
//   int min = firstNumber;
//
//   for (int i = 2; i <= count; i++) {
//     print('Enter number $i:');
//     int number = int.parse(stdin.readLineSync()!);
//
//     if (number > max) {
//       max = number;
//     }
//
//     if (number < min) {
//       min = number;
//     }
//   }
//
//   print('Max number is $max');
//   print('Min number is $min');
// }

void main() {
  try {
    print('How many numbers?');
    int count = readCount();

    if (count <= 0) {
      print('Please enter a positive count.');
      return;
    }

    List<int> numbers = readNumbers(count);

    findMinAndMax(numbers);
  } catch (e) {
    print('Invalid input! Please enter valid integers.');
  }
}

int readCount() {
  print('How many numbers?');
  return int.parse(stdin.readLineSync()!);
}

List<int> readNumbers(int count) {
  print('Enter $count numbers:');

  List<String> input = stdin.readLineSync()!.trim().split(' ');

  if (input.length != count) {
    throw FormatException('Please enter exactly $count numbers.');
  }

  List<int> numbers = [];

  for (int i = 0; i < count; i++) {
    numbers.add(int.parse(input[i]));
  }

  return numbers;
}

void findMinAndMax(List<int> numbers) {
  int max = numbers[0];
  int min = numbers[0];

  for (int number in numbers) {
    if (number > max) {
      max = number;
    } else if (number < min) {
      min = number;
    }
  }

  print('Max number is $max');
  print('Min number is $min');
}
