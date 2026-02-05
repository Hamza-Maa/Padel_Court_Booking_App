class UserEntity {
  final String id;
  final String name;
  final String surname;
  final String email;
  final String phone;
  final String password;
  final double points;
  final bool isAdmin;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserEntity({
    required this.id,
    required this.name,
    required this.surname,
    required this.email,
    required this.phone,
    required this.password,
    required this.points,
    required this.isAdmin,
    required this.createdAt,
    required this.updatedAt,
  });

  UserEntity copyWith({
    String? id,
    String? name,
    String? surname,
    String? email,
    String? phone,
    String? password,
    double? points,
    bool? isAdmin,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserEntity(
    id: id ?? this.id,
    name: name ?? this.name,
    surname: surname ?? this.surname,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    password: password ?? this.password,
    points: points ?? this.points,
    isAdmin: isAdmin ?? this.isAdmin,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
