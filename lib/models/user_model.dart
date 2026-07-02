class UserModel {
  final String uid;
  final String email;
  final String name;
  final String avatarUrl;
  final String bio;
  final String role; // 'client' or 'admin'

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.avatarUrl,
    this.bio = '',
    this.role = 'client',
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'avatarUrl': avatarUrl,
      'bio': bio,
      'role': role,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      avatarUrl: map['avatarUrl'] ?? '',
      bio: map['bio'] ?? '',
      role: map['role'] ?? 'client',
    );
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? name,
    String? avatarUrl,
    String? bio,
    String? role,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      role: role ?? this.role,
    );
  }
}
