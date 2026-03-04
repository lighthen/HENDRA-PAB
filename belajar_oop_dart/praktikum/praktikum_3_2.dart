//1. parsing JSON ke object model
class UserModel {
  final String id;
  final String username;

  UserModel({required this.id, required this.username});

  // factory constructor untuk memetakan JSON API
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username_api_field'],
    );
  }
}

//2. singelton untuk service API agar hemat koneksi HTTP
class ApiClient {
  static final ApiClient _instance = ApiClient._insternal();
  ApiClient._insternal() {
    print('instance ApiClient dibuat (hanya 1 kali seumurhidup aplikasi!)');
  }
  factory ApiClient() => _instance;
}

void main() {
  //simulasi dari response API (internet)
  Map<String, dynamic> responseAPI = {
    'id': 'U01',
    'username_api_field': 'flutter_ninja'
  };
  var user = UserModel.fromJson(responseAPI);
  print('data dimuat: ${user.id} - ${user.username}');

  //menguji singelton API
  var client1 = ApiClient();
  var client2 = ApiClient();
  print("client1 & client2 adalah objek yang sama? ${identical(client1, client2)}");
}