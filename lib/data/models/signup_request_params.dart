class SignupRequestParams {
  final String email;
  final String firstName;
  final String lastName;
  final String password;
  final String passwordConfirmation;

  SignupRequestParams({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.passwordConfirmation,
  });

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': firstName,
      'lastName': lastName,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }

  factory SignupRequestParams.fromMap(Map<String, dynamic> map) {
    return SignupRequestParams(
      email: map['email'] as String,
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      password: map['password'] as String,
      passwordConfirmation: map['passwordConfirmation'] as String,
    );
  }
}
