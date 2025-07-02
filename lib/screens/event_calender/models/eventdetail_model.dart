class EventDetails {
  VenueLocation? venueLocation;
  String? title;
  List<String>? image;
  String? description;
  String? constituencyId;
  CategoryDetail? category;
  String? venue;
  double? latitude;
  double? longitude;
  String? status;
  String? createdBy;
  String? time;
  String? endTime;
  bool? isFeedback;
  bool? isRsvp;
  dynamic isLive;
  bool? isActive;
  bool? isDelete;
  dynamic sId;
  String? date;
  String? createdAt;
  String? updatedAt;
  int? iV;
  dynamic totalAttendees;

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
        this.endTime,
        this.isFeedback,
        this.isRsvp,
        this.isLive,
        this.isActive,
        this.isDelete,
        this.sId,
        this.date,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.totalAttendees,

      });

  EventDetails.fromJson(Map<String, dynamic> json) {
    venueLocation = json['venue_location'] != null
        ? VenueLocation.fromJson(json['venue_location'])
        : null;
    title = json['title'];
    image = json['image'].cast<String>();
    description = json['description'];
    constituencyId = json['constituency_id'];
    category = json['category'] != null
        ? CategoryDetail.fromJson(json['category'])
        : null;
    venue = json['venue'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    status = json['status'];
    createdBy = json['created_by'];
    time = json['time'];
    endTime = json['end_Time'];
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
    totalAttendees = json['total_attendees'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (venueLocation != null) {
      data['venue_location'] = venueLocation!.toJson();
    }
    data['title'] = title;
    data['image'] = image;
    data['description'] = description;
    data['constituency_id'] = constituencyId;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    data['venue'] = venue;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['status'] = status;
    data['created_by'] = createdBy;
    data['time'] = time;
    data['end_Time'] = endTime;
    data['is_feedback'] = isFeedback;
    data['is_rsvp'] = isRsvp;
    data['is_live'] = isLive;
    data['is_active'] = isActive;
    data['is_delete'] = isDelete;
    data['_id'] = sId;
    data['date'] = date;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['__v'] = iV;
    data['total_attendees'] = totalAttendees;
    return data;
  }
}
class CategoryDetail {
  String? name;
  String? sId;

  CategoryDetail({this.name, this.sId});

  CategoryDetail.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['_id'] = sId;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['coordinates'] = coordinates;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question_id'] = questionId;
    data['question'] = question;
    data['type'] = type;
    if (percentages != null) {
      data['percentages'] = percentages!;
    }
    if (responses != null) {
      data['responses'] = responses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}