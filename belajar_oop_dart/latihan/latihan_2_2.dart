//parent class
class BaseDialog {
  void show() => print('Menampilkan pop up dilayar');
}

//child class mewarisi BaseDialog
class ErrorDialog extends BaseDialog {
  final String errorMessage;
  ErrorDialog(this.errorMessage);

  void logError() => print('menyimpan log Error: $errorMessage');
}

void main() {
  var dialog = ErrorDialog('koneksi terputus!'); // membuat instance dari ErrorDialog
  dialog.show(); // method dari BaseDialog
  dialog.logError(); // method dari ErrorDialog
}
