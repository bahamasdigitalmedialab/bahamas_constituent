class ProfileModel {
  final bool status;
  final String message;
  final String? statusText;
  final int exeTime;
  final UserModel data;
  final String? token;

  ProfileModel({
    required this.status,
    required this.message,
    required this.statusText,
    required this.exeTime,
    required this.data,
    this.token,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      status: json['status'],
      message: json['message'],
      statusText: json['statusText'],
      exeTime: json['exeTime'],
      token: json['token'],
      data: UserModel.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'statusText': statusText,
      'exeTime': exeTime,
      'token': token ?? "",
      'data': data.toJson(),
    };
  }
}

class UserModel {
  final String? name;
  final String? email;
  final String? mobileNumber;
  final String? countryCode;
  final String? image;
  final dynamic city;
  final dynamic country;
  final String? bio;
  final String? working_in;
  final String? working_out;
  final String? area;
  final String constituencyId;
  final String gender;
  dynamic dob;
  final String type;
  final String id;
  final String uhid;
  final String password;
  final String createdAt;
  final List<String> interests;
  final String updatedAt;
  final int citizenPoints;

  UserModel({
    this.name,
    this.email,
    this.mobileNumber,
    this.countryCode,
    this.image,
    this.city,
    this.country,
    this.bio,
    this.working_in,
    this.working_out,
    this.area,
    required this.constituencyId,
    required this.gender,
    this.dob,
    required this.type,
    required this.id,
    required this.uhid,
    required this.password,
    required this.createdAt,
    required this.interests,
    required this.updatedAt,
    required this.citizenPoints,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    var interestList = json['interests'] as List;
    List<String> interests = interestList.map((item) => item.toString()).toList();
    return UserModel(
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobileNumber: json['mobile_number'] as String?,
      countryCode: json['country_code'] as String?,
      image: json['image'] as String?,
      city: json['city'] as dynamic,
      country: json['country'] as dynamic,
      bio: json['bio'] as String?,
      working_in: json['working_in'] as String?,
      working_out: json['working_out'] as String?,
      area: json['area'] as String?,
      constituencyId: json['constituency_id'] ?? '',
      gender: json['gender'] ?? '',
      dob: json['dob'] ?? '',
      type: json['type'] ?? '',
      id: json['_id'] ?? '',
      uhid: json['uhid'] ?? '',
      password: json['password'] ?? '',
      createdAt: json['created_at'] ?? '',
      interests: interests,
      updatedAt: json['updated_at'] ?? '',
      citizenPoints: json['citizen_points'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'mobile_number': mobileNumber,
      'country_code': countryCode,
      'image': image,
      'city': city,
      'country': country,
      'bio': bio,
      'working_in': working_in,
      'working_out': working_out,
      'area': area,
      'constituency_id': constituencyId,
      'gender': gender,
      'dob': dob,
      'type': type,
      '_id': id,
      'uhid': uhid,
      'password': password,
      'created_at': createdAt,
      // 'interests': interests,
      'updated_at': updatedAt,
      'citizen_points': citizenPoints,
    };
  }
}