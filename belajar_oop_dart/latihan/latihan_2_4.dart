//1. abstract class
abstract class BaseWidget {
  void showTooltip() {
    print('Menampilkan tooltip....');
  }
  
  void build(); // abstract method
}

//2. abstract interface class
abstract interface class Clickable {
  void onClick();
}

//3. CustomButton extends BaseWidget dan implements Clickable
class CustomButton extends BaseWidget implements Clickable {
  @override
  void build() {
    print('merender CustomButton ke layar...');
  }

  @override
  void onClick() {
    print('Klik terdeteksi! mengeksekusi aksi...');
  }
}

void main() {
  var button = CustomButton();
  button.showTooltip();
  button.build();
  button.onClick();
}
