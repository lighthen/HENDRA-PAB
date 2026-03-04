//custom exception khusus untuk masalah jaringan/network
class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
}

class UserRepository {
  void fetchUsers(bool hasInternetConnection) {
    try {
      print("memulai request ke server...");
      if (!hasInternetConnection) {
        throw NetworkException("koneksi internet terputus (timeout). "); //memicu error
      }
      print("berhasil mengunduh data user");
    } catch (e) {
      print("error tertangkap di repository! melempar ke ui...");
      rethrow; //melempar ulang error ke UI
    }
  }
}

void main() {
  var repo = UserRepository();
  try {
    repo.fetchUsers(false); //simulasi tidak ada (mati)
  } on NetworkException catch (e) {
    print("UI : Tampilkan Alert -> ${e.message}");
  } catch (e) {
    print("UI : error tidak dikenali");
  } finally {
    print("UI : sembunyikan icon loading (CircularProgressIndicator)");
  }
}