//parent class
class BaseScreen {
  final String routeName;
  BaseScreen({required this.routeName});

  void navigate() => print('berpindah ke layar : $routeName');
}

//child class mewarisi BaseScreen
class ProfileScreen extends BaseScreen {
  final String username;
  ProfileScreen(String routName, this.username) : super(routeName: routName);

  void loadProfile() => print('memuat data profil untuk : $username.....');
}

void main() {
  var profile = ProfileScreen("/profile", "hendra");

  profile.navigate(); // method dari BaseScreen induk
  profile.loadProfile(); // method dari ProfileScreen anak
}