class GoalScreenModelClass {
  bool? status;
  String? message;
  GoalScreenModelClassData? data;

  GoalScreenModelClass({this.status, this.message, this.data});

  GoalScreenModelClass.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new GoalScreenModelClassData.fromJson(json['data']) : null;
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

class GoalScreenModelClassData {
  List<GoalList>? goalList;

  GoalScreenModelClassData({this.goalList});

  GoalScreenModelClassData.fromJson(Map<String, dynamic> json) {
    if (json['goal_list'] != null) {
      goalList = <GoalList>[];
      json['goal_list'].forEach((v) {
        goalList!.add(new GoalList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.goalList != null) {
      data['goal_list'] = this.goalList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GoalList {
  int? id;
  String? title;
  String? description;
  String? image;
  String? featureImage;
  int? isFavorite;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? time;
  List<TitleDescriptions>? titleDescriptions;

  GoalList(
      {this.id,
        this.title,
        this.description,
        this.image,
        this.featureImage,
        this.isFavorite,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.time,
        this.titleDescriptions
      });

  GoalList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    featureImage = json['feature_image'];
    isFavorite = json['is_favorite'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
    data['is_favorite'] = this.isFavorite;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['time'] = this.time;
    if (titleDescriptions != null) {
      data['title_descriptions'] = titleDescriptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}


class TitleDescriptions {
  int? id;
  int? goalId;
  String? title;
  String? description;
  String? createdAt;
  String? updatedAt;

  TitleDescriptions(
      {this.id,
        this.goalId,
        this.title,
        this.description,
        this.createdAt,
        this.updatedAt});

  TitleDescriptions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    goalId = json['goal_id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['goal_id'] = this.goalId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
