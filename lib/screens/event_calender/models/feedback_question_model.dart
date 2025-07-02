class FeedbackListModel {
  int? status;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  FeedbackListModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  FeedbackListModel.fromJson(Map<String, dynamic> json) {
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
  String? eventId;
  String? createdBy;
  bool? isActive;
  bool? isDelete;
  String? sId;
  dynamic qna;
  // List<Qna> qna;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data1(
      {this.eventId,
        this.createdBy,
        this.isActive,
        this.isDelete,
        this.sId,
        required this.qna,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Data1.fromJson(Map<String, dynamic> json) {
    eventId = json['event_id'];
    createdBy = json['created_by'];
    isActive = json['is_active'];
    isDelete = json['is_delete'];
    sId = json['_id'];
    if (json['qna'] != null) {
      qna = <Qna>[];
      json['qna'].forEach((v) {
        qna.add(Qna.fromJson(v));
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['event_id'] = eventId;
    data['created_by'] = createdBy;
    data['is_active'] = isActive;
    data['is_delete'] = isDelete;
    data['_id'] = sId;
    if (qna != null) {
      data['qna'] = qna!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class Qna {
  String? question;
  String? type;
  List<String>? option;
  String? sId;

  Qna({this.question, this.type, this.option, this.sId});

  Qna.fromJson(Map<String, dynamic> json) {
    question = json['question'];
    type = json['type'];
    option = json['option'].cast<String>();
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question'] = question;
    data['type'] = type;
    data['option'] = option;
    data['_id'] = sId;
    return data;
  }
}
