import '../../domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  PostModel({
    required super.id,
    required super.title,
    required super.body,
    required super.isRead,
  });

  factory PostModel.fromJson(Map<String, dynamic> json, bool isRead) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      isRead: isRead,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "body": body,
        "isRead": isRead,
      };
}
