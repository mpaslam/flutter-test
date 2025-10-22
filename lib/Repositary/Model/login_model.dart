import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));
String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  final bool status;
  final bool privilage;
  final Token token;
  final String phone;

  LoginModel({
    required this.status,
    required this.privilage,
    required this.token,
    required this.phone,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        status: json["status"] ?? false,
        privilage: json["privilage"] ?? false,
        token: Token.fromJson(json["token"]),
        phone: json["phone"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "privilage": privilage,
        "token": token.toJson(),
        "phone": phone,
      };
}

class Token {
  final String refresh;
  final String access;

  Token({
    required this.refresh,
    required this.access,
  });

  factory Token.fromJson(Map<String, dynamic> json) => Token(
        refresh: json["refresh"] ?? "",
        access: json["access"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "refresh": refresh,
        "access": access,
      };
}
