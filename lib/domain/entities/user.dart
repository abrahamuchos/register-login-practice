class UserEntity {
  final int id;
  final String name;
  final String lastName;
  final String email;
  final List<String> roles;

  UserEntity({
    required this.id,
    required this.name,
    required this.lastName,
    required this.email,
    required this.roles,
  });

}
