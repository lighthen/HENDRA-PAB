mixin CurrencyFormatter {
  String formatToIDR(int amount) {
    String str = amount.toString();
    String result = '';
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      result = str[i] + result;
      count++;
      if (count % 3 == 0 && i != 0) {
        result = '.' + result;
      }
    }
    return 'Rp $result';
  }
}

class ProductDetailScreen with CurrencyFormatter {
  final int hargaProduk;
  ProductDetailScreen(this.hargaProduk);

  void showPrice() {
    print('harga produk : ${formatToIDR(hargaProduk)}');
  }
}

void main() {
  var screen = ProductDetailScreen(25000);
  screen.showPrice();
}
