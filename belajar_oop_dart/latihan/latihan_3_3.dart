// Custom exception untuk validasi
class ValidationException implements Exception {
  final String message;
  ValidationException(this.message);
}

void saveProfile(String name) {
  if (name == "") {
    throw ValidationException("Nama tidak boleh kosong");
  }
  print("Profil berhasil disimpan untuk $name");
}

void main() {
  try {
    saveProfile(""); // Simulasi input kosong
  } on ValidationException catch (e) {
    print("UI : munculkan pesan error -> ${e.message}");
  } catch (e) {
    print("UI : error tidak dikenali");
  } finally {
    print("UI : selesai memproses aksi simpann");
  }
}
