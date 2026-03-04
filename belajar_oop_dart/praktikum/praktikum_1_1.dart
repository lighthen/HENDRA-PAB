//simulasi membuat coustum widget di flutter

class PrimaryButton {
  String? text;
  String? color;

  //metHOD INI mensimulasikan proses build/rendr di layar
  void render() {
    print('merender tombol bertuliskan $text dengan warna $color');
  }
  
}

void main() {
  //menggunakan komponen yang sudah di buat
  var loginBtn = PrimaryButton();
  loginBtn.text = 'Login';
  loginBtn.color = 'biru';
  loginBtn.render();
}