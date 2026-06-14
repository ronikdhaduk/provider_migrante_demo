class JobCountryByIdModelClass {
  String? status;
  bool? result;
  List<JobCountryDetailsModelClass>? jobCountryDetailsModelClass;

  JobCountryByIdModelClass({this.status, this.result, this.jobCountryDetailsModelClass});

  JobCountryByIdModelClass.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    result = json['result'];
    if (json['data'] != null) {
      jobCountryDetailsModelClass = <JobCountryDetailsModelClass>[];
      json['data'].forEach((v) {
        jobCountryDetailsModelClass!.add(JobCountryDetailsModelClass.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['result'] = result;
    if (this.jobCountryDetailsModelClass != null) {
      data['data'] = this.jobCountryDetailsModelClass!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class JobCountryDetailsModelClass {
  int? id;
  String? title;
  String? companyName;
  String? locationType;
  String? jobType;
  String? salary;
  String? currency;
  bool? isUrgent;
  String? description;
  List<String>? responsibilities;
  String? migrantNote;
  String? migrantNoteTitle;
  String? companyImage;
  String? companyPhone;
  String? companyEmail;
  int? countryId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? time;
  int? applicants;
  String? companyImageUrl;

  JobCountryDetailsModelClass(
      {this.id,
        this.title,
        this.companyName,
        this.locationType,
        this.jobType,
        this.salary,
        this.currency,
        this.isUrgent,
        this.description,
        this.responsibilities,
        this.migrantNote,
        this.migrantNoteTitle,
        this.companyImage,
        this.companyPhone,
        this.companyEmail,
        this.countryId,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.time,
        this.applicants,
        this.companyImageUrl
      });

  JobCountryDetailsModelClass.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    companyName = json['company_name'];
    locationType = json['location_type'];
    jobType = json['job_type'];
    salary = json['salary'];
    currency = json['currency'];
    isUrgent = json['is_urgent'];
    description = json['description'];
    responsibilities = json['responsibilities'].cast<String>();
    migrantNote = json['migrant_note'];
    migrantNoteTitle = json['migrant_note_title'];
    companyImage = json['company_image'];
    companyPhone = json['company_phone'];
    companyEmail = json['company_email'];
    countryId = json['country_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    time = json['time'];
    applicants = json['applicants'];
    companyImageUrl = json['company_image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['company_name'] = companyName;
    data['location_type'] = locationType;
    data['job_type'] = jobType;
    data['salary'] = salary;
    data['currency'] = currency;
    data['is_urgent'] = isUrgent;
    data['description'] = description;
    data['responsibilities'] = responsibilities;
    data['migrant_note'] = migrantNote;
    data['migrant_note_title'] = migrantNoteTitle;
    data['company_image'] = companyImage;
    data['company_phone'] = companyPhone;
    data['company_email'] = companyEmail;
    data['country_id'] = countryId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['time'] = time;
    data['applicants'] = applicants;
    data['company_image_url'] = companyImageUrl;
    return data;
  }
}
