import 'dart:io';

void main() {
  stdout.write("masukan nilai anda: ");
  var nilai1 = stdin.readLineSync();
  int nilai2 = int.parse('$nilai1');
  if (nilai2 > 70) {
    print('anda lulus');
  } else {
    print('anda gagal :(');
  }
}