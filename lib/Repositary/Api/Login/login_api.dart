import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:machinetestt/Repositary/Api/api_client.dart';
import 'package:machinetestt/Repositary/Model/login_model.dart';

class LoginApi {
  ApiClient apiClient = ApiClient();
  String trendingpath = 'otp_verified';

  Future<LoginModel> postuserdata({
    required String phoneNumber,
    required String countryCode,
  }) async {
    var body = {"phone": phoneNumber, "country_code": countryCode};

    if (kDebugMode) {
      print("Body: $body");
    }

    Response response = await apiClient.invokeAPI(trendingpath, 'POST', body);

    if (kDebugMode) {
      print("Response: ${response.body}");
    }

    return LoginModel.fromJson(jsonDecode(response.body));
  }
}
