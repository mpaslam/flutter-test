// To parse this JSON data, do
//
//     final createMyFeedModel = createMyFeedModelFromJson(jsonString);

import 'dart:convert';

CreateMyFeedModel createMyFeedModelFromJson(String str) => CreateMyFeedModel.fromJson(json.decode(str));

String createMyFeedModelToJson(CreateMyFeedModel data) => json.encode(data.toJson());

class CreateMyFeedModel {
    bool status;
    String message;

    CreateMyFeedModel({
        required this.status,
        required this.message,
    });

    factory CreateMyFeedModel.fromJson(Map<String, dynamic> json) => CreateMyFeedModel(
        status: json["status"],
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
    };
}
