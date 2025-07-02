class ResourceCategory {
  int? status;
  String? statusText;
  String? message;
  ResourceCategoryList? list;
  int? exeTime;

  ResourceCategory(
      {this.status, this.statusText, this.message, this.list, this.exeTime});

  ResourceCategory.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    list = json['data'] != null ? ResourceCategoryList.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['statusText'] = statusText;
    data['message'] = message;
    if (list != null) {
      data['data'] = list!.toJson();
    }
    data['exeTime'] = exeTime;
    return data;
  }
}

class ResourceCategoryList {
  List<ResourceCategoryDetail>? resourceCategoryDetail;

  ResourceCategoryList({this.resourceCategoryDetail});

  ResourceCategoryList.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      resourceCategoryDetail = <ResourceCategoryDetail>[];
      json['data'].forEach((v) {
        resourceCategoryDetail!.add(ResourceCategoryDetail.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (resourceCategoryDetail != null) {
      data['data'] =
          resourceCategoryDetail!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ResourceCategoryDetail {
  String? image;
  String? category;

  ResourceCategoryDetail({this.image, this.category});

  ResourceCategoryDetail.fromJson(Map<String, dynamic> json) {
    image = json['image'];
    category = json['category'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image'] = image;
    data['category'] = category;
    return data;
  }
}
