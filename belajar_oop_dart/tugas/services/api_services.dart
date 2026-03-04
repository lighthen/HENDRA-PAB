class ApiService {
  // Instance tunggal statis
  static final ApiService _instance = ApiService._internal();

  // Factory constructor mengembalikan instance yang sama
  factory ApiService() {
    return _instance;
  }

  // Constructor private
  ApiService._internal();
}