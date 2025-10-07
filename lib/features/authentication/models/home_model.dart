class BannerModel {
  final int? id;
  final String? title;
  final String? imageUrl;
  final String? linkUrl;
  final bool? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  BannerModel({
    this.id,
    this.title,
    this.imageUrl,
    this.linkUrl,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'],
      title: json['title'],
      imageUrl: json['image_url'],
      linkUrl: json['link_url'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
    );
  }
}