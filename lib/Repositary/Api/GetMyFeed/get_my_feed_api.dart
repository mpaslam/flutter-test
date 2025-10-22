import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:machinetestt/Repositary/Api/api_client.dart';
import 'package:machinetestt/Repositary/Model/get_my_feed_model.dart';

class GetMyFeedApi {
  ApiClient apiClient = ApiClient();
  String trendingpath = 'my_feed';

  Future<GetMyFeedModel> get() async {
    var body = {};

    if (kDebugMode) {
      print("Body: $body");
    }

    Response response = await apiClient.invokeAPI(trendingpath, 'GET', body);

    if (kDebugMode) {
      print("Response: ${response.body}");
    }

    return GetMyFeedModel.fromJson(jsonDecode(response.body));
  }
}
