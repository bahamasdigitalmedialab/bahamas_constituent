class FaqQuestionModel {
  int? status;
  String? statusText;
  String? message;
  FaqQuestion? faqQuestion;
  int? exeTime;

  FaqQuestionModel(
      {this.status,
        this.statusText,
        this.message,
        this.faqQuestion,
        this.exeTime});

  FaqQuestionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    faqQuestion = json['data'] != null
        ? FaqQuestion.fromJson(json['data'])
        : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['statusText'] = statusText;
    data['message'] = message;
    if (faqQuestion != null) {
      data['data'] = faqQuestion!.toJson();
    }
    data['exeTime'] = exeTime;
    return data;
  }
}

class FaqQuestion {
  List<FaqQuestionList>? faqQuestionList;

  FaqQuestion({this.faqQuestionList});

  FaqQuestion.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      faqQuestionList = <FaqQuestionList>[];
      json['data'].forEach((v) {
        faqQuestionList!.add(FaqQuestionList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (faqQuestionList != null) {
      data['data'] =
          faqQuestionList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FaqQuestionList {
  String? question;
  String? category;
  bool? isActive;
  bool? isDelete;
  String? sId;
  String? answer;
  int? iV;
  String? createdAt;
  String? updatedAt;

  FaqQuestionList(
      {this.question,
        this.category,
        this.isActive,
        this.isDelete,
        this.sId,
        this.answer,
        this.iV,
        this.createdAt,
        this.updatedAt});

  FaqQuestionList.fromJson(Map<String, dynamic> json) {
    question = json['question'];
    category = json['category'];
    isActive = json['is_active'];
    isDelete = json['is_delete'];
    sId = json['_id'];
    answer = json['answer'];
    iV = json['__v'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question'] = question;
    data['category'] = category;
    data['is_active'] = isActive;
    data['is_delete'] = isDelete;
    data['_id'] = sId;
    data['answer'] = answer;
    data['__v'] = iV;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
