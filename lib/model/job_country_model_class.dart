class JobCountryModelClass {
  String? status;
  bool? result;
  List<Data>? data;

  JobCountryModelClass({this.status, this.result, this.data});

  JobCountryModelClass.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    result = json['result'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['result'] = result;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? name;
  String? flagImage;
  String? headerImage;
  int? id;
  int? orderId;

  Data({this.name, this.flagImage, this.headerImage, this.id, this.orderId});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    flagImage = json['flag_image'];
    headerImage = json['header_image'];
    id = json['id'];
    orderId = json['order_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['flag_image'] = flagImage;
    data['header_image'] = headerImage;
    data['id'] = id;
    data['order_id'] = orderId;
    return data;
  }
}
