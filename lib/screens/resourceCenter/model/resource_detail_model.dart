class ResourceDetail {
  int? status;
  String? statusText;
  String? message;
  ResourcesList? data;
  int? exeTime;

  ResourceDetail(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  ResourceDetail.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? ResourcesList.fromJson(json['data']) : null;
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

class ResourcesList {
  List<ResourceList>? resourceList;

  ResourcesList({this.resourceList});

  ResourcesList.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      resourceList = <ResourceList>[];
      json['data'].forEach((v) {
        resourceList!.add(ResourceList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (resourceList != null) {
      data['data'] = resourceList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ResourceList {
  dynamic title;
  String? description;
  String? image;
  String? tags;
  dynamic category;
  bool? archived;
  bool? isActive;
  bool? isDelete;
  String? sId;
  String? createdAt;
  String? updatedAt;
  int? iV;

  ResourceList(
      {this.title,
        this.description,
        this.image,
        this.tags,
        this.category,
        this.archived,
        this.isActive,
        this.isDelete,
        this.sId,
        this.createdAt,
        this.updatedAt,
        this.iV});

  ResourceList.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    image = json['image'];
    tags = json['tags'];
    category = json['category'];
    archived = json['archived'];
    isActive = json['is_active'];
    isDelete = json['is_delete'];
    sId = json['_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['description'] = description;
    data['image'] = image;
    data['tags'] = tags;
    data['category'] = category;
    data['archived'] = archived;
    data['is_active'] = isActive;
    data['is_delete'] = isDelete;
    data['_id'] = sId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
