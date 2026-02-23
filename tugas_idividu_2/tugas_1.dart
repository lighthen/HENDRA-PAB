void main() {
  //buat variabel defaulty dulu (kosongan)
  bool kartu;  //untuk menyimpan status kepemilikan kartu (true/false)
  int belanja;  //untuk menyimpan total belanja 
  int diskon = 0;  //menyimpan besar diskon (default 0)

  kartu = true;//memiliki kartu (true)
  belanja = 600000;//total berbelanja

  //cek kondisi pembeli untuk memnentukan diskonyA
  //jika pembeli memiliki karu dan belanja di atas 100.000 maka diskon 15.000
  //jika pembeli memiliki kartu dan belanja di atas 500.000 maka diskon 50.000
  if (kartu == true) {
    if (belanja > 100000) { 
      diskon = 15000; 
    } else { 
      if (belanja > 500000) {
        diskon = 50000;  
      }
    }
    //jika tidak memiliki kartu dan belanja di atas 100ribu maka diskon 5.000
  } else {  
    if (belanja > 100000) {   
      diskon = 5000;      
    }
  }

  //menampilkan struk belanja di kopkar polinra
  print('===STRUK BELANJA KOPKAR POLINDRA===');
  print('Total Belanja: Rp ${belanja}');
  print('Diskon: Rp ${diskon}');
  print('---TOTAL BAYAR---');
  print('Rp ${belanja - diskon}');
  print('===TERIMAKASIH :)===');
}

