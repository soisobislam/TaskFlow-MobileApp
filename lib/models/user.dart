class User {
  final int id;
  final String name;
  final String email;
  final String? emailVerifiedAt;
  final String? createdAt;
  final String? updatedAt;
  final String role;
  final String? avatar;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    required this.role,
    this.avatar,
  });

  // ============================================================
  // CREATE USER FROM JSON
  // ============================================================

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      role: json['role'] ?? 'employee',
      avatar: json['avatar'],
    );
  }

  // ============================================================
  // CONVERT USER TO JSON
  // ============================================================

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'email_verified_at': emailVerifiedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'role': role,
      'avatar': avatar,
    };
  }

  // ============================================================
  // ROLE HELPERS
  // ============================================================

  bool get isAdmin {
    return role.toLowerCase() == 'admin';
  }

  bool get isManager {
    return role.toLowerCase() == 'manager';
  }

  bool get isEmployee {
    return role.toLowerCase() == 'employee';
  }
}
