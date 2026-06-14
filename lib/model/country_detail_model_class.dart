class CountryDetailModelClass {
  bool? status;
  String? message;
  Data? data;

  CountryDetailModelClass({this.status, this.message, this.data});

  CountryDetailModelClass.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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
  Country? country;

  Data({this.country});

  Data.fromJson(Map<String, dynamic> json) {
    country =
    json['country'] != null ? Country.fromJson(json['country']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (country != null) {
      data['country'] = country!.toJson();
    }
    return data;
  }
}

class Country {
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
  List<CountryContact>? countryContact;

  Country(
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
        this.time,
        this.countryContact});

  Country.fromJson(Map<String, dynamic> json) {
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
    if (json['country_contact'] != null) {
      countryContact = <CountryContact>[];
      json['country_contact'].forEach((v) {
        countryContact!.add(CountryContact.fromJson(v));
      });
    }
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
    data['time'] = this.time;
    if (countryContact != null) {
      data['country_contact'] =
          countryContact!.map((v) => v.toJson()).toList();
    }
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

class CountryContact {
  int? id;
  String? countryId;
  int? orderId;
  String? name;
  String? phones;
  String? emails;
  String? whatsapp;
  String? facebook;
  String? website;
  String? latitude;
  String? longitude;
  String? otherInfo;
  String? logo;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  List<String>? emailList;
  List<String>? phoneList;

  CountryContact(
      {this.id,
        this.countryId,
        this.orderId,
        this.name,
        this.phones,
        this.emails,
        this.whatsapp,
        this.facebook,
        this.website,
        this.latitude,
        this.longitude,
        this.otherInfo,
        this.logo,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.emailList,
        this.phoneList});

  CountryContact.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    countryId = json['country_id'];
    orderId = json['order_id'];
    name = json['name'];
    phones = json['phones'];
    emails = json['emails'];
    whatsapp = json['whatsapp'];
    facebook = json['facebook'];
    website = json['website'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    otherInfo = json['other_info'];
    logo = json['logo'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    emailList = json['email_list'].cast<String>();
    phoneList = json['phone_list'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['country_id'] = countryId;
    data['order_id'] = orderId;
    data['name'] = name;
    data['phones'] = phones;
    data['emails'] = emails;
    data['whatsapp'] = whatsapp;
    data['facebook'] = facebook;
    data['website'] = website;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['other_info'] = otherInfo;
    data['logo'] = logo;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['email_list'] = emailList;
    data['phone_list'] = phoneList;
    return data;
  }
}
