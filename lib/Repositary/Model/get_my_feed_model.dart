import 'dart:convert';

import 'post_data.dart'; // ✅ 1. ADD THIS IMPORT

GetMyFeedModel getMyFeedModelFromJson(String str) => GetMyFeedModel.fromJson(json.decode(str));
String getMyFeedModelToJson(GetMyFeedModel data) => json.encode(data.toJson());

class GetMyFeedModel {
    int count;
    String? next;
    String? previous;
    List<Result> results; // This now also refers to the unified Result class

    GetMyFeedModel({
        required this.count,
        this.next,
        this.previous,
        required this.results,
    });

    factory GetMyFeedModel.fromJson(Map<String, dynamic> json) => GetMyFeedModel(
        count: json["count"],
        next: json["next"],
        previous: json["previous"],
        results: List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "count": count,
        "next": next,
        "previous": previous,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
    };
}

// ✅ 2. DELETE the old Result and User classes that were here.