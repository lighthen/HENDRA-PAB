//bikin class namanya kotak menggunakan name optional parameter dan kata kunci required untuk properti lebal dan tinggi, method hitung luas nama file latihan_1 

class Kotak {
  double lebar;
  double tinggi;

  Kotak({required this.lebar, required this.tinggi});
  double hitungLuas() => lebar * tinggi;
}

void main() {
  var kotak1 = Kotak(lebar: 5.0, tinggi: 3.0);
  print("By Hendra");
  print('Luas kotak: ${kotak1.hitungLuas()}');
}