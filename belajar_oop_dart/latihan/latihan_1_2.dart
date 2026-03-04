class ProductCard {
  final String productName;
  final double price;

  //named constructor dengan required
  const ProductCard({required this.productName, required this.price});

  void build() => print('Membangun Card: $productName dengan harga (RP $price)');

}

void main() {
  //pembuatan objek menggunakan const
  const productCard1 = ProductCard(productName: "mouse wireless", price: 150000.0);
  const productCard2 = ProductCard(productName: "mouse wireless", price: 150000.0);

  productCard1.build();

  //membuktikan efisiensi memori: avatar1 dan avatar 2 menujuk ke lokasi memori yang sama
  print('card1 dan card2 dimemori yang sama? ${identical(productCard1, productCard2)}');
}

