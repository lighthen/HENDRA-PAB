//buat class CustomText yang mempresentasikan teks dilayar

class CustomText {
  String? content;
  double? fontSize;

  void render() {
    print('menampilkan teks $content dengan ukuran font $fontSize');
  }
}

void main() {
  var titleText = CustomText();
  titleText.content = 'Hallo Flutter';
  titleText.fontSize = 16.5;
  titleText.render();
}