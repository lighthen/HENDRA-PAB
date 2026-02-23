void main() {
  //contoh pemggunaan foreach pada map
  Map<String, int> nilaiSiswa = {
    'Hendra': 90,
    'Audy': 85,
    'Nurfa': 88
  };

  //ada 2 parameter: (kunci, nilai)
  nilaiSiswa.forEach((nama, skor) {
    print('$nama mendapatkan nilai $skor');
  });
}

