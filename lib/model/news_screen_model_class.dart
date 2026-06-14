class NewsScreenModelClassNew {
  bool? status;
  String? message;
  List<NewsScreenModelClassNewData>? data;

  NewsScreenModelClassNew({this.status, this.message, this.data});

  NewsScreenModelClassNew.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <NewsScreenModelClassNewData>[];
      json['data'].forEach((v) {
        data!.add(new NewsScreenModelClassNewData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NewsScreenModelClassNewData {
  int? id;
  String? title;
  String? description;
  String? image;
  String? featureImage;
  int? featured;
  String? tags;
  String? datetime;
  int? isFavorite;
  String? deletedAt;
  String? time;
  List<TitleDescriptions>? titleDescriptions;

  NewsScreenModelClassNewData(
      {this.id,
        this.title,
        this.description,
        this.image,
        this.featureImage,
        this.featured,
        this.tags,
        this.datetime,
        this.isFavorite,
        this.deletedAt,
        this.time,
        this.titleDescriptions
      });


  NewsScreenModelClassNewData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    featureImage = json['feature_image'];
    featured = json['featured'];
    tags = json['tags'];
    datetime = json['datetime'];
    isFavorite = json['is_favorite'];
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
    data['title'] = this.title;
    data['description'] = this.description;
    data['image'] = this.image;
    data['feature_image'] = this.featureImage;
    data['featured'] = this.featured;
    data['tags'] = this.tags;
    data['datetime'] = this.datetime;
    data['is_favorite'] = this.isFavorite;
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