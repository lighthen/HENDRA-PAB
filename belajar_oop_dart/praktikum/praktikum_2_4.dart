//1. abstract class (diturunan dengan 'extends')
//bisa berisi method yang memiliki body dan method abstract (tanpa body)
abstract class BaseService {
  //method biasa bisa langsung dipanggil oleh child
  void logActivity(String message) {
    print('[LOG SERVICE]: $message');
  }

  //abstrak method wajib ditimpa @override oleh child
  void fetchApiData();
}

//2. interface diimplementasikan dengan 'implements'
//memaksa class ini hanya sebagai kontrak tidak boleh ada fungsi bawaan didalamnya
abstract interface class Syncable {
  void syncToLocal();
}

//3. implementasi keduanya
//mengambil method dari BaseService dan Syncable
class UserService extends BaseService implements Syncable {
  @override
  void fetchApiData() {
    //contoh implementasi method dari BaseService
    logActivity('menghubungi endpoint /users...');
    print('data pengguna berhasil diunduh');
    
  }

  @override
  void syncToLocal() {
    print("menyimpan data pengguna ke db sqlite lokal...");
    }
}

void main() {
  UserService userService = UserService();
  userService.fetchApiData();
  userService.syncToLocal();
}