class CityModel {
  int? status;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  CityModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  CityModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['statusText'] = statusText;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['exeTime'] = exeTime;
    return data;
  }
}

class Data {
  List<Data1>? data1;

  Data({this.data1});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data1 = <Data1>[];
      json['data'].forEach((v) {
        data1!.add(Data1.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (data1 != null) {
      data['data'] = data1!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data1 {
  String? name;
  int? id;
  dynamic country;
  dynamic state;
  int? stateId;
  String? stateName;
  String? stateCode;
  int? countryId;
  String? countryCode;
  String? countryName;
  String? latitude;
  String? longitude;
  bool? isActive;
  String? sId;
  String? wikiDataId;

  Data1(
      {this.name,
        this.id,
        this.country,
        this.state,
        this.stateId,
        this.stateName,
        this.stateCode,
        this.countryId,
        this.countryCode,
        this.countryName,
        this.latitude,
        this.longitude,
        this.isActive,
        this.sId,
        this.wikiDataId});

  Data1.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    id = json['id'];
    country = json['country'];
    state = json['state'];
    stateId = json['state_id'];
    stateName = json['state_name'];
    stateCode = json['state_code'];
    countryId = json['country_id'];
    countryCode = json['country_code'];
    countryName = json['country_name'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    isActive = json['is_active'];
    sId = json['_id'];
    wikiDataId = json['wikiDataId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['id'] = id;
    data['country'] = country;
    data['state'] = state;
    data['state_id'] = stateId;
    data['state_name'] = stateName;
    data['state_code'] = stateCode;
    data['country_id'] = countryId;
    data['country_code'] = countryCode;
    data['country_name'] = countryName;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['is_active'] = isActive;
    data['_id'] = sId;
    data['wikiDataId'] = wikiDataId;
    return data;
  }
}
