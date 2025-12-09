class UserModel {
   String name;
  final String email;
  final String id;
  final String password;
  final String role;

  UserModel({
    required this.email,
    required this.id,
    required this.name,
    required this.password,
    required this.role,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'] ?? "",
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      password: json['password'] ?? "",
      role: json['role'] ?? "User",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "password": password,
      "role": role,
    };
  }

  void updateProfile({required String name}) {
    this.name = name;
  }
}
