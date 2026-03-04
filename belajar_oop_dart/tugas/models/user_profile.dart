class UserProfile {
  final String id;
  final String name;

  // Constructor biasa
  UserProfile({required this.id, required this.name});

  // Factory Constructor untuk parsing JSON
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      name: json['name'],
    );
  }
}