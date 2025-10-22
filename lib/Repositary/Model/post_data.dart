// lib/models/post_data.dart

// This file now contains the shared classes for your posts.

class Result {
    int id;
    String description;
    String image;
    String video;
    List<dynamic> likes;
    List<dynamic> dislikes;
    List<dynamic> bookmarks;
    List<dynamic> hide;
    DateTime createdAt;
    bool follow;
    User user;

    Result({
        required this.id,
        required this.description,
        required this.image,
        required this.video,
        required this.likes,
        required this.dislikes,
        required this.bookmarks,
        required this.hide,
        required this.createdAt,
        required this.follow,
        required this.user,
    });

    factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        description: json["description"],
        image: json["image"],
        video: json["video"],
        likes: List<dynamic>.from(json["likes"].map((x) => x)),
        dislikes: List<dynamic>.from(json["dislikes"].map((x) => x)),
        bookmarks: List<dynamic>.from(json["bookmarks"].map((x) => x)),
        hide: List<dynamic>.from(json["hide"].map((x) => x)),
        createdAt: DateTime.parse(json["created_at"]),
        follow: json["follow"],
        user: User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "image": image,
        "video": video,
        "likes": List<dynamic>.from(likes.map((x) => x)),
        "dislikes": List<dynamic>.from(dislikes.map((x) => x)),
        "bookmarks": List<dynamic>.from(bookmarks.map((x) => x)),
        "hide": List<dynamic>.from(hide.map((x) => x)),
        "created_at": createdAt.toIso8601String(),
        "follow": follow,
        "user": user.toJson(),
    };
}

class User {
    int id;
    String? name;
    String? image;

    User({
        required this.id,
        this.name,
        this.image,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
    };
}