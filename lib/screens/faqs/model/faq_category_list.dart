class FaqCategory {
  int? status;
  String? statusText;
  String? message;
  FaqCategoryList? data;
  int? exeTime;

  FaqCategory(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  FaqCategory.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? FaqCategoryList.fromJson(json['data']) : null;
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

class FaqCategoryList {
  List<String>? list;

  FaqCategoryList({this.list});

  FaqCategoryList.fromJson(Map<String, dynamic> json) {
    list = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = list;
    return data;
  }
}
