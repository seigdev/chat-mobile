import 'package:chatapp/app/shared/shared.dart';

class UserModel {
  String id;
  String name;
  String emailAddress;
  String phoneNumber;

  static String get cachedUserID => CacheStorage.fetchString("userID") ?? "";

  static String get cachedEmail => CacheStorage.fetchString("userEmail") ?? "";

  UserModel({
    required this.id,
    required this.name,
    required this.emailAddress,
    required this.phoneNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        name: json["name"],
        emailAddress: json["emailAddress"],
        phoneNumber: json["phoneNumber"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "emailAddress": emailAddress,
        "phoneNumber": phoneNumber,
      };
}
