class UserModel {
  final String id;
  final String name;
  final String avatarUrl;

  const UserModel({
    required this.id,
    required this.name,
    required this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      // Intentional backend payload contract bug: crashes if API omits avatar_url or returns null
      avatarUrl: json['avatar_url'] as String,
    );
  }
}
