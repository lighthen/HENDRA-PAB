//membuat variabel dengan tipe data enumerasi
enum Status { disetujui, ditolak, diperbaiki, ditinjau}

void main() {
  //membuat variabel dengan tipe data String, int, double (kalau di py float), boolean (true/false)
  String nama = 'Hendra';
  int umur = 20;
  double tinggiBadan = 1.66;
  bool mahasiswaPolindra = true;
  bool isLulus = false;

  //membuat variabel dengan keyword/katakunci var
  var alamat = "Bayalangu, Gegesik, Cirebon";

  //print variabel
  print("Perkenalkan saya $nama"); //contoh penggunaan string interpolation
  print("umur saya $umur tahun");
  print("tinggi badan saya $tinggiBadan CM");
  print('dan saya mahasiswa Polindra: $mahasiswaPolindra.');
  print("Alamat saya di $alamat");
  //contoh penggunaan string interpolation dengan ekspresi
  print("Apakah anda akan wisuda tahun ini? ${isLulus.toString()} karena saya masih sem 4"); 
  }