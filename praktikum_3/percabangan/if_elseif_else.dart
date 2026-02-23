import 'dart:io';

void main() {
  stdout.write("masukan nilai anda: ");
  var nilai1 = stdin.readLineSync();
  int nilai2 = int.parse('$nilai1');
  if (nilai2 > 90) {
    print('grade A');
  } else if (nilai2 > 80) {
    print('grade B');
  } else if (nilai2 > 70) {
    print('grade C');
  } else if (nilai2 > 60) {
    print('grade D');
  } else {
    print('nilai anda E');
  }
}
