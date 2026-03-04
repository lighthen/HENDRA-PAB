// Interface (Kontrak)
abstract interface class PaymentGateway {
  void processPayment(int amount);
}

// Implementasi Konkret
class MidtransGateway implements PaymentGateway {
  @override
  void processPayment(int amount) {
    print("Memproses pembayaran sebesar Rp $amount via Midtrans...");
    print("Pembayaran Berhasil!");
  }
}