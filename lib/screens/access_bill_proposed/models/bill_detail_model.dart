class BillDetailModel {
  int? status;
  String? statusText;
  String? message;
  BillDetail? data;
  int? exeTime;

  BillDetailModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  BillDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? BillDetail.fromJson(json['data']) : null;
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

class BillDetail {
  String? title;
  String? titleId;
  String? description;
  String? location;
  ReportedBy? reportedBy;
  Logs? logs;
  String? status;
  bool? isDelete;
  List<String>? media;
  List<String>? attachments;
  String? sId;
  String? assignedTo;
  String? constituency;
  String? dateReported;
  String? updatedAt;

  BillDetail(
      {this.title,
        this.titleId,
        this.description,
        this.location,
        this.reportedBy,
        this.logs,
        this.status,
        this.isDelete,
        this.media,
        this.attachments,
        this.sId,
        this.assignedTo,
        this.constituency,
        this.dateReported,
        this.updatedAt});

  BillDetail.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    titleId = json['title_id'];
    description = json['description'];
    location = json['location'];
    reportedBy = json['bill_proposed_by'] != null
        ? ReportedBy.fromJson(json['bill_proposed_by'])
        : null;
    logs = json['logs'] != null ? Logs.fromJson(json['logs']) : null;
    status = json['status'];
    isDelete = json['is_delete'];
    media = json['media']?.cast<String>();
    attachments = json['attachments'].cast<String>();
    sId = json['_id'];
    assignedTo = json['assigned_to'];
    constituency = json['constituency'];
    dateReported = json['date_proposed'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['title_id'] = titleId;
    data['description'] = description;
    data['location'] = location;
    if (reportedBy != null) {
      data['bill_proposed_by'] = reportedBy!.toJson();
    }
    if (logs != null) {
      data['logs'] = logs!.toJson();
    }
    data['status'] = status;
    data['is_delete'] = isDelete;
    data['media'] = media;
    data['attachments'] = attachments;
    data['_id'] = sId;
    data['assigned_to'] = assignedTo;
    data['constituency'] = constituency;
    data['date_proposed'] = dateReported;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class ReportedBy {
  String? name;
  String? image;
  String? location;
  String? sId;

  ReportedBy({this.name, this.image, this.location, this.sId});

  ReportedBy.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
    location = json['location'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['image'] = image;
    data['location'] = location;
    data['_id'] = sId;
    return data;
  }
}

class Logs {
  String? open;
  String? inProgress;
  dynamic resolved;

  Logs({this.open, this.inProgress, this.resolved});

  Logs.fromJson(Map<String, dynamic> json) {
    open = json['Open'];
    inProgress = json['In Progress'];
    resolved = json['Resolved']; // Note: You had 'resolved' (lowercase), now aligning with JSON key casing
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (open != null) {
      data['Open'] = open;
    }
    if (inProgress != null) {
      data['In Progress'] = inProgress;
    }
    if (resolved != null) {
      data['Resolved'] = resolved;
    }
    return data;
  }
}