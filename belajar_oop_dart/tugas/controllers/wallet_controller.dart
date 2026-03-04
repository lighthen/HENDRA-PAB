// Custom Exception
class InsufficientBalanceException implements Exception {
  final String message;
  InsufficientBalanceException(this.message);
}

// Mixin untuk fitur keamanan
mixin SecurityMixin {
  void authenticateAndTransfer(int amount, int currentBalance) {
    if (currentBalance < amount) {
      throw InsufficientBalanceException("Saldo tidak cukup untuk transfer!");
    }
    print("Transfer Rp $amount berhasil dilakukan.");
  }
}

// Controller Utama
class WalletController with SecurityMixin {
  // Encapsulation (Private Variable)
  int _balance = 0;

  // Getter untuk mengakses saldo
  int get balance => _balance;

  // Method untuk menambah saldo
  void topUp(int amount) {
    _balance += amount;
    print("Top Up berhasil. Saldo sekarang: Rp $_balance");
  }
}