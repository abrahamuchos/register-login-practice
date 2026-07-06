import 'package:register_login_practice/domain/entities/user.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.name,
    required super.lastName,
    required super.email,
    required super.roles,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;

    return UserModel(
      id: data['id'] as int,
      name: data['name'] as String,
      lastName: data['lastName'] as String,
      email: data['email'] as String,
      roles: List<String>.from(data['roles'] as Iterable),
    );
  }
}
