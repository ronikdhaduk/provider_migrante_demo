class LoginModelClass {
  bool? result;
  String? message;
  Data? data;

  LoginModelClass({this.result, this.message, this.data});

  LoginModelClass.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? name;
  dynamic address;
  dynamic contactNo;
  String? email;
  dynamic emailVerifiedAt;
  dynamic state;
  dynamic city;
  dynamic pinCode;
  int? role;
  dynamic appleId;
  String? fcmToken;
  String? forgotPasswordOtp;
  String? forgotPasswordOtpExpiry;
  String? onlineStatus;
  String? chatRoomId;
  String? sex;
  String? age;
  String? favoriteNewsIds;
  String? favoriteGoalIds;
  dynamic favoriteCountryIds;
  int? countryId;
  dynamic profileImage;
  String? dateOfBirth;
  dynamic goggleId;
  int? isActive;
  int? isDelete;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? aiRes;
  String? accessToken;
  dynamic country;

  Data(
      {this.id,
        this.name,
        this.address,
        this.contactNo,
        this.email,
        this.emailVerifiedAt,
        this.state,
        this.city,
        this.pinCode,
        this.role,
        this.appleId,
        this.fcmToken,
        this.forgotPasswordOtp,
        this.forgotPasswordOtpExpiry,
        this.onlineStatus,
        this.chatRoomId,
        this.sex,
        this.age,
        this.favoriteNewsIds,
        this.favoriteGoalIds,
        this.favoriteCountryIds,
        this.countryId,
        this.profileImage,
        this.dateOfBirth,
        this.goggleId,
        this.isActive,
        this.isDelete,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.aiRes,
        this.accessToken,
        this.country});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    contactNo = json['contact_no'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    state = json['state'];
    city = json['city'];
    pinCode = json['pincode'];
    role = json['role'];
    appleId = json['apple_id'];
    fcmToken = json['fcm_token'];
    forgotPasswordOtp = json['forgot_password_otp'];
    forgotPasswordOtpExpiry = json['forgot_password_otp_expiry'];
    onlineStatus = json['online_status'];
    chatRoomId = json['chat_room_id'];
    sex = json['sex'];
    age = json['age'];
    favoriteNewsIds = json['favorite_news_ids'];
    favoriteGoalIds = json['favorite_goal_ids'];
    favoriteCountryIds = json['favorite_country_ids'];
    countryId = json['country_id'];
    profileImage = json['profile_image'];
    dateOfBirth = json['date_of_birth'];
    goggleId = json['goggle_id'];
    isActive = json['is_active'];
    isDelete = json['is_delete'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    aiRes = json['ai_res'];
    accessToken = json['access_token'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['address'] = address;
    data['contact_no'] = contactNo;
    data['email'] = email;
    data['email_verified_at'] = emailVerifiedAt;
    data['state'] = state;
    data['city'] = city;
    data['pincode'] = pinCode;
    data['role'] = role;
    data['apple_id'] = appleId;
    data['fcm_token'] = fcmToken;
    data['forgot_password_otp'] = forgotPasswordOtp;
    data['forgot_password_otp_expiry'] = forgotPasswordOtpExpiry;
    data['online_status'] = onlineStatus;
    data['chat_room_id'] = chatRoomId;
    data['sex'] = sex;
    data['age'] = age;
    data['favorite_news_ids'] = favoriteNewsIds;
    data['favorite_goal_ids'] = favoriteGoalIds;
    data['favorite_country_ids'] = favoriteCountryIds;
    data['country_id'] = countryId;
    data['profile_image'] = profileImage;
    data['date_of_birth'] = dateOfBirth;
    data['goggle_id'] = goggleId;
    data['is_active'] = isActive;
    data['is_delete'] = isDelete;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['ai_res'] = aiRes;
    data['access_token'] = accessToken;
    data['country'] = country;
    return data;
  }
}
