import 'dart:io'; //import library agar user nanti bisa memasukkan input
//tugas individu 1
//buatlah program dart yang menerima input nama matakuliah, nilai uts, nilai uas, nilai tugas 
//kemudian semua nilai di jumlah dan dibagi 3 untuk mendapatkan nilai akhir

void main() {
  print('Masukkan nama: '); //meminta user memasukkan nama
  String? nama = stdin.readLineSync();

  print('Masukkan nama mata kuliah: '); //mwminta user memasukkan nama mata kuliah
  String? mataKuliah = stdin.readLineSync(); 

  print('Masukkan nilai UTS: '); //meminta user memasukkan nilai UTS
  String? utsInput = stdin.readLineSync(); 
  double uts = double.parse(utsInput ?? '0'); 

  print('Masukkan nilai UAS: '); //meminta user memasukkan nilai UAS
  String? uasInput = stdin.readLineSync();
  double uas = double.parse(uasInput ?? '0'); 

  print('Masukkan nilai tugas: '); //meminta user memasukkan nilai tugas
  String? tugasInput = stdin.readLineSync();
  double tugas = double.parse(tugasInput ?? '0'); 

  double nilaiAkhir = (uts + uas + tugas) / 3; //menghitung nilai akhir

   //mencetak hasil
  print('$nama mendpatkan nilai akhir sebesar:');
  print('Mata Kuliah: $mataKuliah');
  print('Nilai Akhir: ${nilaiAkhir.toStringAsFixed(2)}');
  }