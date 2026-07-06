import 'package:register_login_practice/domain/entities/auth_user.dart';

class AuthModel extends AuthUserEntity {
   AuthModel({
    required super.token,
    required super.tokenType,
    required super.expiresIn,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    final dataNode = json['data'] as Map<String, dynamic>;

    return AuthModel(
      token: dataNode['token'] as String,
      tokenType: dataNode['tokenType'] as String,
      expiresIn: dataNode['expiresIn'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'token': token,
        'tokenType': tokenType,
        'expiresIn': expiresIn,
      }
    };
  }
}