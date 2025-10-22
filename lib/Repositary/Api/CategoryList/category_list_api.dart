import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:machinetestt/Repositary/Api/api_client.dart';
import 'package:machinetestt/Repositary/Model/category_list_model.dart';

class CategoryListApi {
  ApiClient apiClient = ApiClient();
  String trendingpath = 'category_list';

  Future<CategoryListModel> get() async {
    var body = {};

    if (kDebugMode) {
      print("Body: $body");
    }

    Response response = await apiClient.invokeAPI(trendingpath, 'GET', body);

    if (kDebugMode) {
      print("Response: ${response.body}");
    }

    return CategoryListModel.fromJson(jsonDecode(response.body));
  }
}
