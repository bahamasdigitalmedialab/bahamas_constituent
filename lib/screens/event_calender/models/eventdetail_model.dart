class EventDetails {
  VenueLocation? venueLocation;
  String? title;
  List<String>? image;
  String? description;
  String? constituencyId;
  dynamic category;
  String? venue;
  double? latitude;
  double? longitude;
  String? status;
  String? createdBy;
  String? time;
  bool? isFeedback;
  bool? isRsvp;
  dynamic isLive;
  bool? isActive;
  bool? isDelete;
  String? sId;
  String? date;
  String? createdAt;
  String? updatedAt;
  int? iV;

  EventDetails(
      {this.venueLocation,
        this.title,
        this.image,
        this.description,
        this.constituencyId,
        this.category,
        this.venue,
        this.latitude,
        this.longitude,
        this.status,
        this.createdBy,
        this.time,
        this.isFeedback,
        this.isRsvp,
        this.isLive,
        this.isActive,
        this.isDelete,
        this.sId,
        this.date,
        this.createdAt,
        this.updatedAt,
        this.iV});

  EventDetails.fromJson(Map<String, dynamic> json) {
    venueLocation = json['venue_location'] != null
        ? new VenueLocation.fromJson(json['venue_location'])
        : null;
    title = json['title'];
    image = json['image'].cast<String>();
    description = json['description'];
    constituencyId = json['constituency_id'];
    category = json['category'];
    venue = json['venue'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    status = json['status'];
    createdBy = json['created_by'];
    time = json['time'];
    isFeedback = json['is_feedback'];
    isRsvp = json['is_rsvp'];
    isLive = json['is_live'];
    isActive = json['is_active'];
    isDelete = json['is_delete'];
    sId = json['_id'];
    date = json['date'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.venueLocation != null) {
      data['venue_location'] = this.venueLocation!.toJson();
    }
    data['title'] = this.title;
    data['image'] = this.image;
    data['description'] = this.description;
    data['constituency_id'] = this.constituencyId;
    data['category'] = this.category;
    data['venue'] = this.venue;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['time'] = this.time;
    data['is_feedback'] = this.isFeedback;
    data['is_rsvp'] = this.isRsvp;
    data['is_live'] = this.isLive;
    data['is_active'] = this.isActive;
    data['is_delete'] = this.isDelete;
    data['_id'] = this.sId;
    data['date'] = this.date;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class VenueLocation {
  String? type;
  List<double>? coordinates;

  VenueLocation({this.type, this.coordinates});

  VenueLocation.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'].cast<double>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['coordinates'] = this.coordinates;
    return data;
  }
}

class FeedbackSummary {
  String? questionId;
  String? question;
  String? type;
  Map<String, dynamic>? percentages;
  List<dynamic>? responses;

  FeedbackSummary(
      {this.questionId,
        this.question,
        this.type,
        this.percentages,
        this.responses});

  FeedbackSummary.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    question = json['question'];
    type = json['type'];
    percentages = json['percentages'];
    if (json['responses'] != null) {
      responses = <dynamic>[];
      json['responses'].forEach((v) {
        responses!.add(responses);
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question_id'] = this.questionId;
    data['question'] = this.question;
    data['type'] = this.type;
    if (this.percentages != null) {
      data['percentages'] = this.percentages!;
    }
    if (this.responses != null) {
      data['responses'] = this.responses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}