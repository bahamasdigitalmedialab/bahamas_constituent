class Constituency {
  final String id;
  final String name;
  final bool isActive;
  final bool isDelete;
  final String createdAt;
  final String updatedAt;
  final int v;

  Constituency({
    required this.id,
    required this.name,
    required this.isActive,
    required this.isDelete,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Constituency.fromJson(Map<String, dynamic> json) {
    return Constituency(
      id: json['_id'],
      name: json['name'],
      isActive: json['is_active'],
      isDelete: json['is_delete'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      v: json['__v'],
    );
  }
}