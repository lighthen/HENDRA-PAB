//1. public class (bisa diakses dari file mana saja)
//ini adalah simulasi dari SatatefulWidget di flutter

class CounterWidget {
  final String title;
  CounterWidget({required this.title});

  //method untuk memanggil private class
  _CounterState createState() => _CounterState();
}

//2. private class (hanya bisa diakses dalam file yang sama)
class _CounterState {
  int _count = 0;

  //getter
  int get counter => _count;

  //method untuk memodifikasi private state
  void increment() {
    _count++;
    print('logika state : data _count diubah menjadi $_count');
  }

  //method build UI
  void build(CounterWidget widget) {
    print('merender UI [${widget.title}] -> teks angka dilayar : $_count');
  }
}

void main() {
  //membuat instance dari public class
  var myWidget = CounterWidget(title : "penghitung tiket");

  //dalam realita flutter, pemanggilan ini otomatis oleh sistem kita simulasikan
  var state = myWidget.createState();

  state.build(myWidget); //render awal
  state.increment(); //aksi tombol ditekan
  state.build(myWidget); //render ulang ui dengan data baru (rebuild)

  //catatan : jika kode ini dipanggil dari file main.dart yang berbeda
  //anda sama sekali tidak bisa menulis kode : var stateRahasisa = _CounterState(); 
}