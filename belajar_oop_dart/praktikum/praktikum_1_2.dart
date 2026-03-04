class UserAvatar {
  final String imageUrl;
  final double size;

  //named constructor dengan required
  const UserAvatar({required this.imageUrl, required this.size});

  void build() => print('Memuat avatar dari $imageUrl (ukuran : $size)');

}

void main() {
  //pembuatan objek menggunakan const
  const avatar1 = UserAvatar(imageUrl: "profile_1.png", size: 40.0);
  const avatar2 = UserAvatar(imageUrl: "profile_2.png", size: 40.0);

  avatar1.build();

  //membuktikan efisiensi memori: avatar1 dan avatar 2 menujuk ke lokasi memori yang sama
  print('apakah avatar1 identik dengan avatar2? ${identical(avatar1, avatar2)}');
}

