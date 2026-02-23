void main() {
  var cemilan = ["Comro", "gehu", "cilok", "cireng", "SawitDB"];
  print ("Daftar cemilan: $cemilan");
  print("===========");
  for (var makanan in cemilan) {
    print(makanan);
  }
  print('===========');
  print('total cemilan: ${cemilan.length}');

}