import 'package:rallyup/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.name,
    required super.surname,
    required super.email,
    required super.phone,
    required super.password,
    required super.points,
    required super.isAdmin,
    required super.createdAt,
    required super.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as String,
    name: json['name'] as String,
    surname: json['surname'] as String,
    email: json['email'] as String,
    phone: json['phone'] as String,
    password: json['password'] ?? '',
    points: (json['points'] as num).toDouble(),
    isAdmin: json['is_admin'] ?? json['isAdmin'] as bool,
    createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updated_at'] ?? json['updatedAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'surname': surname,
    'email': email,
    'phone': phone,
    'points': points,
    'is_admin': isAdmin,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  UserModel copyWith({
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
  }) => UserModel(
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
