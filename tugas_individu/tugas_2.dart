 //fungsi utama yang menjadi titik awal program kalau tidak ada fungsi main, program tidak akan berjalan
void main() {  
  List<Map<String, dynamic>> mahasiswa = [ // membuat variabel list dengan nama mahasiswa berisi maap
    { //map data mahasiswa pertama
      "nim": "09030015",
      "nama": "Udin",
      "matkul": ["PW", "PBO", "PFB"]
    },
    { //map data mahasiswa kedua
      "nim": "09030016",
      "nama": "Joko",
      "matkul": ["BASDAT", "RPL"]
    }
  ];

  // Menampilkan data
  for (int i = 0; i < mahasiswa.length; i++) {
    print("Mahasiswa ke-${i + 1}"); //i + 1 biar awalannya 1 bukan 0
    print("NIM   : ${mahasiswa[i]['nim']}");
    print("Nama  : ${mahasiswa[i]['nama']}");
    print("Matkul:");

    // Ambil list matkul
    List matkul = mahasiswa[i]['matkul'];

    for (int j = 0; j < matkul.length; j++) {
      print("  ${j + 1}. ${matkul[j]}");
    }
  }
}
