//public class (bisa diakses dari file mana saja)
//simulasi seperti StatefulWidget praktikum 2.1, tapi untuk switch on/off

class SwitchWidget {
  final String label;
  SwitchWidget({required this.label});

  // method untuk memanggil private class
  _SwitchState createState() => _SwitchState();
}

//private class (hanya bisa diakses dalam file yang sama)
class _SwitchState {
  bool _isOn = false;

  //getter
  bool get isOn => _isOn;

  //method untuk toggle state
  void toggle() {
    _isOn = !_isOn;
    print('logika state : switch ${_isOn ? 'ditekan!' : 'ditekan!'}');
  }

  // method build UI
  void build(SwitchWidget widget) {
    print('merender UI [${widget.label}] -> status switch saat ini: ${_isOn ? '[menyala]' : '[mati]'}');
  }
}

void main() {
  // membuat instance dari public class
  var mySwitch = SwitchWidget(label: "Lampu Kamar kos");

  // simulasi pemanggilan createState
  var state = mySwitch.createState();

  state.build(mySwitch); //render awal
  state.toggle(); //aksi toggle pertama
  state.build(mySwitch); //render ulang
  state.toggle(); //aksi toggle kedua
  state.build(mySwitch); //render ulang
}


