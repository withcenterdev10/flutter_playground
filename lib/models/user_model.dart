class UserModel {
  UserModel({
    required this.name,
    required this.email,
    required this.password,
    this.nickname,
    this.gender,
    this.birthday,
  });

  final String name;
  final String? nickname;
  final String? gender;
  final String? birthday;
  final String email;
  final String password;
}
