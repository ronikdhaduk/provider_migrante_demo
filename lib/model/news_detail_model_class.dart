class NewsDetailModelClass {
  bool? status;
  String? message;
  Data? data;

  NewsDetailModelClass({this.status, this.message, this.data});

  NewsDetailModelClass.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  News? news;

  Data({this.news});

  Data.fromJson(Map<String, dynamic> json) {
    news = json['news'] != null ? new News.fromJson(json['news']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.news != null) {
      data['news'] = this.news!.toJson();
    }
    return data;
  }
}

class News {
  int? id;
  int? is_favorite;
  String? title;
  String? description;
  String? image;
  int? featured;
  String? tags;
  String? datetime;
  String? deletedAt;
  String? time;
  List<TitleDescriptions>? titleDescriptions;

  News(
      {this.id,
        this.is_favorite,
        this.title,
        this.description,
        this.image,
        this.featured,
        this.tags,
        this.datetime,
        this.deletedAt,
        this.time,
        this.titleDescriptions
      });

  News.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    is_favorite = json['is_favorite'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    featured = json['featured'];
    tags = json['tags'];
    datetime = json['datetime'];
    deletedAt = json['deleted_at'];
    time = json['time'];
    if (json['title_descriptions'] != null) {
      titleDescriptions = <TitleDescriptions>[];
      json['title_descriptions'].forEach((v) {
        titleDescriptions!.add(TitleDescriptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['is_favorite'] = this.is_favorite;
    data['title'] = this.title;
    data['description'] = this.description;
    data['image'] = this.image;
    data['featured'] = this.featured;
    data['tags'] = this.tags;
    data['datetime'] = this.datetime;
    data['deleted_at'] = this.deletedAt;
    data['time'] = this.time;
    if (titleDescriptions != null) {
      data['title_descriptions'] = titleDescriptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TitleDescriptions {
  int? id;
  int? newsId;
  String? title;
  String? description;
  String? createdAt;
  String? updatedAt;

  TitleDescriptions(
      {this.id,
        this.newsId,
        this.title,
        this.description,
        this.createdAt,
        this.updatedAt});

  TitleDescriptions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    newsId = json['news_id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['news_id'] = this.newsId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}