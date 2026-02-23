import 'dart:io';

void main() {
  LibraryManagementSystem().run();
}

class LibraryManagementSystem {
  //dynamic collections untuk menyimpan data buku, mahasiswa, dan peminjaman
  List<Map<String, dynamic>> books = [];
  List<Map<String, dynamic>> students = [];
  List<Map<String, dynamic>> borrowings = [];
  
  //agar id otomatis 1 bukan 0
  int bookIdCounter = 1;
  
  void run() {
    print('========================================');
    print('SISTEM MANAJEMEN PERPUSTAKAAN POLINDRA');
    print('========================================\n');
    
    //inisialisasi data awal (minimal 2 buku sesuai soal)
    initializeData();
    
    //menu
    showMainMenu();
  }
  
  void initializeData() {
    print('Inisialisasi Data Awal...\n');
    
    //input buku min 2
    while (books.length < 2) {
      print('Masukkan data buku ke-${books.length + 1}:');
      addBookByInput();
    }
    
    //konfirmasi apakah ingin tambah buku lagi
    while (true) {
      stdout.write('\nTambah buku lagi? (y/n): ');
      String? choice = stdin.readLineSync()?.toLowerCase();
      if (choice == 'y' || choice == 'ya') {
        addBookByInput();
      } else {
        break;
      }
    }
    
    //nginput data mahasiswa
    while (true) {
      stdout.write('\nTambah data mahasiswa? (y/n): ');
      String? choice = stdin.readLineSync()?.toLowerCase();
      if (choice == 'y' || choice == 'ya') {
        addStudentByInput();
      } else {
        break;
      }
    }
    
    print('\n========================================');
    print('Data awal berhasil disimpan!');
    print('========================================');
  }
  
  void showMainMenu() {
    while (true) {
      print('\n\nMENU UTAMA PERPUSTKAAN POLINDRA');
      print('1. Tambah Buku');
      print('2. Tambah Mahasiswa');
      print('3. Pinjam Buku');
      print('4. Lihat Data Buku');
      print('5. Lihat Data Mahasiswa');
      print('6. Lihat Data Peminjaman');
      print('7. Keluar');
      stdout.write('\nPilih menu (1-7): ');
      
      String? choice = stdin.readLineSync();
      
      if (choice == '1') {
        addBookByInput();
      } else if (choice == '2') {
        addStudentByInput();
      } else if (choice == '3') {
        borrowBook();
      } else if (choice == '4') {
        displayBooks();
      } else if (choice == '5') {
        displayStudents();
      } else if (choice == '6') {
        displayBorrowings();
      } else if (choice == '7') {
        print('\nTerima kasih telah menggunakan sistem ini!');
        exit(0);
      } else {
        print('\nPilihan tidak valid!');
      }
      
      stdout.write('\nTekan ENTER untuk melanjutkan...');
      stdin.readLineSync();
    }
  }
  
  //method nambah buku
  void addBookByInput() {
    print('\n--- TAMBAH BUKU ---');
    
    stdout.write('Judul buku: ');
    String? title = stdin.readLineSync();
    if (title == null || title.trim().isEmpty) {
      print('ERROR: Judul buku tidak boleh kosong!');
      return;
    }
    // Cek duplikasi judul
    if (isBookTitleDuplicate(title)) {
      print('ERROR: Judul buku sudah ada!');
      return;
    }
    
    stdout.write('Penerbit: ');
    String? publisher = stdin.readLineSync();
    if (publisher == null || publisher.trim().isEmpty) {
      print('ERROR: Penerbit tidak boleh kosong!');
      return;
    }
    
    stdout.write('Stok (minimal 2): ');
    String? stockStr = stdin.readLineSync();
    int? stock = int.tryParse(stockStr ?? '');
    if (stock == null) {
      print('ERROR: Stok harus berupa angka!');
      return;
    }
    //stok min 2
    if (stock < 2) {
      print('ERROR: Stok buku harus minimal 2!');
      return;
    }
    
    //tambah buku ke collection
    books.add({
      'id': bookIdCounter.toString().padLeft(3, '0'),
      'judul': title,
      'penerbit': publisher,
      'stok': stock
    });
    
    print('\nBuku berhasil ditambahkan dengan ID: ${bookIdCounter.toString().padLeft(3, '0')}');
    bookIdCounter++;
  }
  
  //method untuk menambah mahasiswa
  void addStudentByInput() {
    print('\n--- TAMBAH MAHASISWA ---');
    
    stdout.write('NIM: ');
    String? nim = stdin.readLineSync();
    if (nim == null || nim.trim().isEmpty) {
      print('ERROR: NIM tidak boleh kosong!');
      return;
    }
    //cek duplikasi NIM
    if (isStudentNimDuplicate(nim)) {
      print('ERROR: NIM sudah ada!');
      return;
    }
    
    stdout.write('Nama: ');
    String? name = stdin.readLineSync();
    if (name == null || name.trim().isEmpty) {
      print('ERROR: Nama mahasiswa tidak boleh kosong!');
      return;
    }
    //cek duplikasi nama
    if (isStudentNameDuplicate(name)) {
      print('ERROR: Nama mahasiswa sudah ada!');
      return;
    }
    
    //tambah mahasiswa ke collection
    students.add({
      'nim': nim,
      'nama': name
    });
    
    print('\nMahasiswa berhasil ditambahkan!');
  }
  
  //method untuk meminjam buku
  void borrowBook() {
    print('\n--- PINJAM BUKU ---');
    //tampilkan data mahasiswa
    if (students.isEmpty) {
      print('ERROR: Tidak ada data mahasiswa!');
      return;
    }
    displayStudents();
    stdout.write('\nMasukkan NIM mahasiswa: ');
    String? nim = stdin.readLineSync();
    if (nim == null || nim.trim().isEmpty) {
      print('ERROR: NIM tidak boleh kosong!');
      return;
    }
    //cari mahasiswa
    var student = students.firstWhere(
      (s) => s['nim'] == nim,
      orElse: () => {}
    );
    if (student.isEmpty) {
      print('ERROR: Mahasiswa dengan NIM $nim tidak ditemukan!');
      return;
    }
    //cek jumlah peminjaman mahasiswa (maksimal 2)
    int borrowCount = borrowings.where((b) => b['nim'] == nim).length;
    if (borrowCount >= 2) {
      print('ERROR: Mahasiswa sudah meminjam 2 buku (batas maksimal)!');
      return;
    }
    // Tampilkan data buku yang tersedia
    print('\nDaftar Buku Tersedia:');
    displayBooks();
    stdout.write('\nMasukkan ID buku yang akan dipinjam: ');
    String? bookId = stdin.readLineSync();
    if (bookId == null || bookId.trim().isEmpty) {
      print('ERROR: ID buku tidak boleh kosong!');
      return;
    }
    // Cari buku
    var book = books.firstWhere(
      (b) => b['id'] == bookId,
      orElse: () => {}
    );
    if (book.isEmpty) {
      print('ERROR: Buku dengan ID $bookId tidak ditemukan!');
      return;
    }
    // Cek stok buku (tidak boleh dipinjam jika stok = 1)
    if (book['stok'] == 1) {
      print('ERROR: Stok buku tinggal 1, tidak dapat dipinjam!');
      return;
    }
    // Cek apakah buku sudah dipinjam mahasiswa ini
    bool alreadyBorrowed = borrowings.any(
      (b) => b['nim'] == nim && b['book_id'] == bookId
    );
    if (alreadyBorrowed) {
      print('ERROR: Mahasiswa sudah meminjam buku ini!');
      return;
    }
    // Kurangi stok buku
    book['stok'] = book['stok'] - 1;
    // Tambah data peminjaman
    borrowings.add({
      'nim': nim,
      'nama': student['nama'],
      'book_id': bookId,
      'judul': book['judul']
    });
    print('\nPeminjaman berhasil!');
    print('Buku "${book['judul']}" berhasil dipinjam oleh ${student['nama']}');
    print('Sisa stok: ${book['stok']}');
  }
  
  // Method untuk menampilkan semua buku
  void displayBooks() {
    print('\n========================================');
    print('DATA BUKU');
    print('========================================');
    print('${'ID'.padRight(5)} ${'Judul'.padRight(25)} ${'Penerbit'.padRight(15)} ${'Stok'}');
    print('----------------------------------------');
    if (books.isEmpty) {
      print('Tidak ada data buku');
    } else {
      for (var book in books) {
        print('${book['id'].toString().padRight(5)} ${book['judul'].toString().padRight(25)} ${book['penerbit'].toString().padRight(15)} ${book['stok']}');
      }
    }
  }
  
  // Method untuk menampilkan semua mahasiswa
  void displayStudents() {
    print('\n========================================');
    print('DATA MAHASISWA POLINDRA');
    print('========================================');
    print('${'NIM'.padRight(12)} ${'Nama'}');
    print('----------------------------------------');
    if (students.isEmpty) {
      print('Tidak ada data mahasiswa');
    } else {
      for (var student in students) {
        print('${student['nim'].toString().padRight(12)} ${student['nama']}');
      }
    }
  }
  
  // Method untuk menampilkan data peminjaman
  void displayBorrowings() {
    print('\n========================================');
    print('DATA PEMINJAMAN BUKU');
    print('========================================');
    
    if (borrowings.isEmpty) {
      print('Tidak ada data peminjaman');
      return;
    }
    
    // Group by mahasiswa
    var studentNims = borrowings.map((b) => b['nim']).toSet();
    int no = 1;
    
    for (var nim in studentNims) {
      var studentBorrowings = borrowings.where((b) => b['nim'] == nim).toList();
      var studentName = studentBorrowings[0]['nama'];
      
      print('\nNo: $no');
      print('NIM: $nim');
      print('Nama: $studentName');
      print('Buku yang Dipinjam:');
      print('  ${'ID'.padRight(5)} ${'Judul'}');
      print('  ${'--'.padRight(5)} ${'-----'}');
      
      for (var borrowing in studentBorrowings) {
        print('  ${borrowing['book_id'].padRight(5)} ${borrowing['judul']}');
      }
      
      no++;
    }
  }
  
  // Helper method untuk cek duplikasi judul buku
  bool isBookTitleDuplicate(String title) {
    return books.any((book) => book['judul'].toString().toLowerCase() == title.toLowerCase());
  }
  
  // Helper method untuk cek duplikasi NIM mahasiswa
  bool isStudentNimDuplicate(String nim) {
    return students.any((student) => student['nim'].toString() == nim);
  }
  
  // Helper method untuk cek duplikasi nama mahasiswa
  bool isStudentNameDuplicate(String name) {
    return students.any((student) => student['nama'].toString().toLowerCase() == name.toLowerCase());
  }
}