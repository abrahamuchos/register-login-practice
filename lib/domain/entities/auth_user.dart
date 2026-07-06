class AuthUserEntity {
  final String token;
  final String tokenType;
  final int expiresIn;

  AuthUserEntity({
    required this.token,
    required this.tokenType,
    required this.expiresIn,
  });
}
