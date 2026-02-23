void main() {
  //deklarasi map cara pertama
  var mahasiswa = <int, String>{
    1: "fulan",
    2: "fulanah",
  };
  print("Nama mahasiswa 1: ${mahasiswa[1]}");

  //deklarasi map cara kedua
  Map nilai = {'joko' : 89, 'Udin': 90};
  print(nilai);

  //deklarasi map cara ketiga
  var mataKuliah = {1 : "PBO", 2 : "PAB"};
  print(mataKuliah[2]);

  //deklarasi map cara keempat
  var email = new Map();
  email[1] = "fulan@gmail.com";
  email[2] = "fulanah@gmail.com";
  print(email);
  }
