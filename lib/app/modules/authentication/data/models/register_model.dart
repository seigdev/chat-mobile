class RegisterModel {
  String name;
  String emailAddress;
  String phoneNumber;
  String password;

  RegisterModel({
    required this.name,
    required this.emailAddress,
    required this.phoneNumber,
    required this.password,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
        name: json["name"],
        emailAddress: json["emailAddress"],
        phoneNumber: json["phoneNumber"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "emailAddress": emailAddress,
        "phoneNumber": phoneNumber,
        "password": password,
      };
}
