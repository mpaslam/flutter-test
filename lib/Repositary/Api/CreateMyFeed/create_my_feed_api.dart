import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:machinetestt/Repositary/Api/api_client.dart';



class CreateMyFeedApi {
  ApiClient apiClient = ApiClient();
  String path = 'my_feed'; 

  Future<String> createPost({
    required File videoFile,
    required File imageFile,
    required String description,
    required List<int> categoryIds,
  }) async {
    final fields = {'desc': description, 'category': jsonEncode(categoryIds)};

    final files = [
      await http.MultipartFile.fromPath('video', videoFile.path),
      await http.MultipartFile.fromPath('image', imageFile.path),
    ];

    if (kDebugMode) {
      print("Sending Post Request to: $path");
      print("Fields: $fields");
      print("Files: [Video: ${videoFile.path}, Image: ${imageFile.path}]");
    }

    http.Response response = await apiClient.invokeAPIMultipart(
      path,
      'POST',
      fields,
      files,
    );

    if (kDebugMode) {
      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");
    }


    if (response.statusCode == 201 || response.statusCode == 202) {
      final responseBody = jsonDecode(response.body);
      return responseBody['message'] ?? 'Feed added successfully';
    } else {
      throw Exception(
        'Failed to create post. Server responded with status ${response.statusCode}',
      );
    }
  }
}