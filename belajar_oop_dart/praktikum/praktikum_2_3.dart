class NotificationService {
  void send(String msg) => print('mengirim notifikasi dasar: $msg');
}

class Pushnotification extends NotificationService {
  @override //menimpa
  void send(String msg) => print('[FCM push notif] muncul dilayar: $msg');
}

class EmailNotification extends NotificationService {
  @override //menimpa
  void send(String msg) => print('[Email] terkirim ke kotak masuk: $msg');
}

void main() {
  NotificationService notif1 = Pushnotification();
  NotificationService notif2 = EmailNotification();

  notif1.send('Ada pesan baru!');
  notif2.send('laporan bulanan anda');
}