import 'dart:io';

void main() {
  //mwnginput jumlah anak ayam dari user
  stdout.write('masukan jumlah anak ayam: ');
  String? input = stdin.readLineSync();
  //parsing input ke int
  int anakAyam = int.parse(input!);
  
  print('Anak ayam turun $anakAyam');
  //loop dari jumlah anak ayam sampai 1
  for (int i = anakAyam; i >= 1; i--) {
    if (i == 1) {
      print('Anak ayam turun $i, mati satu tinggal induknya');
    } else {
      print('Anak ayam turun $i, mati satu tinggal ${i - 1}');
    }
  }
}

