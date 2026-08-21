enum UserRole { CUSTOMER, WORKER, BUSINESS }

class User {
  final String id;
  final String email;
  final UserRole role;
  final String? fullName;

  User({required this.id, required this.email, required this.role, this.fullName});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      role: UserRole.values.firstWhere((e) => e.name == json['role'], orElse: () => UserRole.CUSTOMER),
      fullName: json['fullName'],
    );
  }
}
