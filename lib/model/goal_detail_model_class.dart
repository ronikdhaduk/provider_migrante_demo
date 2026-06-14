class GoalDetailModelClass {
  bool? status;
  String? message;
  GoalDetailModelClassData? goalDetailModelClassDataData;

  GoalDetailModelClass({this.status, this.message, this.goalDetailModelClassDataData});

  GoalDetailModelClass.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    goalDetailModelClassDataData = json['data'] != null ? GoalDetailModelClassData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (goalDetailModelClassDataData != null) {
      data['data'] = goalDetailModelClassDataData!.toJson();
    }
    return data;
  }
}

class GoalDetailModelClassData {
  Goal? goal;

  GoalDetailModelClassData({this.goal});

  GoalDetailModelClassData.fromJson(Map<String, dynamic> json) {
    goal = json['goal'] != null ? Goal.fromJson(json['goal']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (goal != null) {
      data['goal'] = goal!.toJson();
    }
    return data;
  }
}

class Goal {
  int? id;
  int? is_favorite;
  String? title;
  String? description;
  String? image;
  String? featureImage;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? time;
  List<String>? imageList;
  List<TitleDescriptions>? titleDescriptions;

  Goal(
      {this.id,
        this.is_favorite,
        this.title,
        this.description,
        this.image,
        this.featureImage,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.time,
        this.imageList,
        this.titleDescriptions,
      });

  Goal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    is_favorite = json['is_favorite'];
    title = json['title'];
    description = json['description'];
    image = json['image'];
    featureImage = json['feature_image'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    time = json['time'];
    imageList = json['image_list'].cast<String>();
    if (json['title_descriptions'] != null) {
      titleDescriptions = <TitleDescriptions>[];
      json['title_descriptions'].forEach((v) {
        titleDescriptions!.add(TitleDescriptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['is_favorite'] = is_favorite;
    data['title'] = title;
    data['description'] = description;
    data['image'] = image;
    data['feature_image'] = featureImage;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['time'] = time;
    data['image_list'] = imageList;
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