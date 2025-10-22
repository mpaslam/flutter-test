import 'dart:convert';
import 'package:machinetestt/Repositary/Model/post_data.dart';

GetHomeDataModel getHomeDataModelFromJson(String str) => GetHomeDataModel.fromJson(json.decode(str));
String getHomeDataModelToJson(GetHomeDataModel data) => json.encode(data.toJson());

class GetHomeDataModel {
    HomeUser user;
    List<dynamic> banners;
    List<CategoryDict> categoryDict;
    List<Result> results; // This now refers to the unified Result class
    bool status;
    bool next;

    GetHomeDataModel({
        required this.user,
        required this.banners,
        required this.categoryDict,
        required this.results,
        required this.status,
        required this.next,
    });

    factory GetHomeDataModel.fromJson(Map<String, dynamic> json) => GetHomeDataModel(
        user: HomeUser.fromJson(json["user"]),
        banners: List<dynamic>.from(json["banners"].map((x) => x)),
        categoryDict: List<CategoryDict>.from(json["category_dict"].map((x) => CategoryDict.fromJson(x))),
        results: List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
        status: json["status"] ?? false,
        next: json["next"] ?? false,
    );

    Map<String, dynamic> toJson() => {
        "user": user.toJson(),
        "banners": List<dynamic>.from(banners.map((x) => x)),
        "category_dict": List<dynamic>.from(categoryDict.map((x) => x.toJson())),
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
        "status": status,
        "next": next,
    };
}

class HomeUser {
    int id;
    String uniqueId;
    dynamic name;
    String phone;
    dynamic image;
    int coins;
    dynamic credit;
    dynamic debit;

    HomeUser({
        required this.id,
        required this.uniqueId,
        this.name,
        required this.phone,
        this.image,
        required this.coins,
        this.credit,
        this.debit,
    });

    factory HomeUser.fromJson(Map<String, dynamic> json) => HomeUser(
        id: json["id"],
        uniqueId: json["unique_id"],
        name: json["name"],
        phone: json["phone"],
        image: json["image"],
        coins: json["coins"],
        credit: json["credit"],
        debit: json["debit"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "unique_id": uniqueId,
        "name": name,
        "phone": phone,
        "image": image,
        "coins": coins,
        "credit": credit,
        "debit": debit,
    };
}

class CategoryDict {
    // ... (This class also stays here)
    String id;
    String title;

    CategoryDict({
        required this.id,
        required this.title,
    });

    factory CategoryDict.fromJson(Map<String, dynamic> json) => CategoryDict(
        id: json["id"],
        title: json["title"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
    };
}

