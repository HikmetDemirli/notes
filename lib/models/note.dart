class Note {
  String? id;
  String title;
  String content;
  DateTime createdAt;

  Note({this.id, required this.title, required this.content, required this.createdAt});

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
    };
  }
}