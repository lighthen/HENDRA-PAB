class PaymentMethod {
  void processPayment() => print('Memproses pembayaran...');
}

class EWallet extends PaymentMethod {
  @override
  void processPayment() => print('Memproses pemabayaran menggunakan e-wallet (qris)');
}

class BankTransfer extends PaymentMethod {
  @override
  void processPayment() => print('memproses pembayaran menggunakan virtual acount bank indramayu');
}

void main() {
  PaymentMethod metode1 = EWallet();
  PaymentMethod metode2 = BankTransfer();

  metode1.processPayment();
  metode2.processPayment();
}
