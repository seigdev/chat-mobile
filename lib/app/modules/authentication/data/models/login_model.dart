class LoginModel {
  final String emailorPhone;
  final String password;

  LoginModel({
    required this.emailorPhone,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "emailorPhone": emailorPhone,
      "password": password,
    };
  }
}
