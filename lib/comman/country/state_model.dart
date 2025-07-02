class StatesModel {
  bool? status;
  String? message;
   List<StateData>? data;
  int? exeTime;

  StatesModel({this.status, this.message, required this.data, this.exeTime});

  StatesModel.fromJson(Map<String, dynamic> json, this.data) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <StateData>[];
      json['data'].forEach((v) {
        data?.add(StateData.fromJson(v));
      });
    }
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['exeTime'] = exeTime;
    return data;
  }
}

class StateData {
  late final String name;
  dynamic country;
  dynamic countryId;
  dynamic id;
  late final String countryCode;
  late final String countryName;
  late final String stateCode;
  late final String latitude;
  late final String longitude;
  dynamic isActive;
  dynamic sId;
  dynamic type;

  StateData(
      {required this.name,
        this.country,
        this.countryId,
        this.id,
         required this.countryCode,
         required this.countryName,
        required this.stateCode,
        required this.latitude,
        required this.longitude,
        this.isActive,
        this.sId,
        this.type});

  StateData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    country = json['country'];
    countryId = json['country_id'];
    id = json['id'];
    countryCode = json['country_code'];
    countryName = json['country_name'];
    stateCode = json['state_code'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    isActive = json['is_active'];
    sId = json['_id'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['country'] = country;
    data['country_id'] = countryId;
    data['id'] = id;
    data['country_code'] = countryCode;
    data['country_name'] = countryName;
    data['state_code'] = stateCode;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['is_active'] = isActive;
    data['_id'] = sId;
    data['type'] = type;
    return data;
  }
}
