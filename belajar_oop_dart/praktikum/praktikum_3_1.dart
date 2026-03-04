//mixin untuk validasi form
mixin FormValidator {
  bool isEmailValid(String email) => email.contains('@');
  bool isPasswordValid(String password) => password.length >= 8; 
}

//controller menggabungkan logika dan meminjam fitur dari mixin
class LoginController with FormValidator {
  void submitlogin(String email, String password) {
    if (isEmailValid(email) && isPasswordValid(password)) {
      print('validasi sukses! memanggil API login...  ');
    } else {
      print('validasi gagal! periksa format email/password');
    }
  }
}

void main() {
  var controller = LoginController();
  controller.submitlogin("admin_mail.com", "1234");
  controller.submitlogin("admin@mail.com", "passwordKuat");
}