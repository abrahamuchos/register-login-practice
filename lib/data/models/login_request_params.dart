class LoginRequestParms {
  final String email;
  final String password;

  LoginRequestParms({required this.email, required this.password});

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'password': password,
    };
  }

  factory LoginRequestParms.fromMap(Map<String, dynamic> map) {
    return LoginRequestParms(
      email: map['email'] as String,
      password: map['password'] as String,
    );
  }}
