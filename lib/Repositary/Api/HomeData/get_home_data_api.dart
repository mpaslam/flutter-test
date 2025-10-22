import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:machinetestt/Repositary/Api/api_client.dart';
import 'package:machinetestt/Repositary/Model/get_home_data_model.dart';

class GetHomeDataApi {
  ApiClient apiClient = ApiClient();
  String trendingpath = 'home';

  Future<GetHomeDataModel> get() async {
    var body = {};

    if (kDebugMode) {
      print("Body: $body");
    }

    Response response = await apiClient.invokeAPI(trendingpath, 'GET', body);

    if (kDebugMode) {
      print("Response: ${response.body}");
    }

    return GetHomeDataModel.fromJson(jsonDecode(response.body));
  }
}
