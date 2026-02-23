void main() {
  //null safety (?) -> membuat variabel dengan default null
  String? data;

  //null check (!) -> memeriksa variable yang mungkin bernilai null
  var nilai = int.parse(data!);

  print(nilai); //outputnya "unhadled exception: null check operator used on a null value"


}