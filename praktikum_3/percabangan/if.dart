import 'dart:io';

void main() {
  stdout.write("nilai ujian: ");
  var nilai1 = stdin.readLineSync();
  int nilai2 = int.parse('$nilai1');
  if (nilai2 > 70) {
    print('anda lulus');
  }

}