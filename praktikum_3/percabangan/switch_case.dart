import 'dart:io';

main() {
  print('lampu lalu lintas budaran mangga');
  stdout.write("warna: ");
  var warna = stdin.readLineSync();
  String arti;
  switch (warna) {
    case 'merah':
      arti = 'berhenti';
      break;
    case 'kuning':
      arti = 'hati-hati';
      break;
    case 'hijau':
      arti = 'maju';
      break;
    default:
      arti = 'gak ada warna itu';
  }
  print(arti);
}