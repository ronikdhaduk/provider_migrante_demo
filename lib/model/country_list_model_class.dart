class CountryListModelClass {
  bool? status;
  String? message;
  Data? data;

  CountryListModelClass({this.status, this.message, this.data});

  CountryListModelClass.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<CountryList>? countryList;
  Pagination? pagination;

  Data({this.countryList, this.pagination});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['country_list'] != null) {
      countryList = <CountryList>[];
      json['country_list'].forEach((v) {
        countryList!.add(CountryList.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (countryList != null) {
      data['country_list'] = countryList!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class CountryList {
  int? id;
  int? orderId;
  String? name;
  String? description;
  String? flagImage;
  String? headerImage;
  String? legalInfo;
  String? humanItarianInfo;
  int? isFavorite;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  List<String>? headerImageList;
  List<TitleDescriptions>? titleDescriptions;
  String? time;

  CountryList(
      {this.id,
        this.orderId,
        this.name,
        this.description,
        this.flagImage,
        this.headerImage,
        this.legalInfo,
        this.humanItarianInfo,
        this.isFavorite,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.headerImageList,
        this.titleDescriptions,
        this.time});

  CountryList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    name = json['name'];
    description = json['description'];
    flagImage = json['flag_image'];
    headerImage = json['header_image'];
    legalInfo = json['legal_info'];
    humanItarianInfo = json['human_itarian_info'];
    isFavorite = json['is_favorite'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    headerImageList = json['header_image_list'].cast<String>();
    if (json['title_descriptions'] != null) {
      titleDescriptions = <TitleDescriptions>[];
      json['title_descriptions'].forEach((v) {
        titleDescriptions!.add(TitleDescriptions.fromJson(v));
      });
    }
    time = json['time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['order_id'] = orderId;
    data['name'] = name;
    data['description'] = description;
    data['flag_image'] = flagImage;
    data['header_image'] = headerImage;
    data['legal_info'] = legalInfo;
    data['human_itarian_info'] = humanItarianInfo;
    data['is_favorite'] = isFavorite;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['header_image_list'] = headerImageList;
    if (titleDescriptions != null) {
      data['title_descriptions'] =
          titleDescriptions!.map((v) => v.toJson()).toList();
    }
    data['time'] = time;
    return data;
  }
}

class TitleDescriptions {
  int? id;
  int? countryId;
  String? title;
  String? description;
  String? createdAt;
  String? updatedAt;

  TitleDescriptions(
      {this.id,
        this.countryId,
        this.title,
        this.description,
        this.createdAt,
        this.updatedAt});

  TitleDescriptions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    countryId = json['country_id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['country_id'] = countryId;
    data['title'] = title;
    data['description'] = description;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  Pagination({this.currentPage, this.lastPage, this.perPage, this.total});

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = currentPage;
    data['last_page'] = lastPage;
    data['per_page'] = perPage;
    data['total'] = total;
    return data;
  }
}