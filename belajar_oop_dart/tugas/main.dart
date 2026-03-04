import 'models/user_profile.dart';
import 'services/api_services.dart';
import 'services/payment_gateway.dart';
import 'controllers/wallet_controller.dart';

void main() {
  print("===simulasi logic aplikasi e-wallet===");

  //1. menguji singelton & modularity (ApiService)
  var api1 = ApiService();
  var api2 = ApiService();
  if (identical(api1, api2)) {
    print("=>apiservice singelton siap beroperasi");
  }
  //2. menguji factory construktor (parse JSON dari API)
  Map<String, dynamic> jsonResponse = {
    'id': 'USR-99',
    'name': 'Budi Raharjo' 
    };
    var user = UserProfile.fromJson(jsonResponse);
    print("=> Welcome Back, ${user.name} (ID: ${user.id})");

    //3. menguji abstraction (interface) & polymorphism (implementasi metode yang berbeda)
    PaymentGateway payment = MidtransGateway();
    payment.processPayment(50000);
    
    //4. menguji encapsulation, mixin & excaption handling
    var wallet = WalletController();
    wallet.topUp(100000); //saldo jadi 100k

    try {
      print("\nmencoba mentransfer saldo Rp 150.000...");
      //authenticatedAndTransfer berasal dari mixin yang digabung ke Walletcontroller
      //akan melempar InsufficientBalanceException jika saldo < nominal tranfer 
      wallet.authenticateAndTransfer(150000, wallet.balance);
    } on Exception catch (e) {
      print("Transfer gagal: $e");
    } finally {
      print("sesi transaksi ditutup");
    }
}
