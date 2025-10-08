class VerifyPasswordOtpModel {
  String email;
  String token;

  VerifyPasswordOtpModel({
    required this.email,
    required this.token,
  });

  Map<String, dynamic> toJson() {
    return {
      "emailAddress": email,
      "otp": token,
    };
  }
}
