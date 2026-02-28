
class Comment {
  final String user;
  final String text;

  Comment(this.user, this.text);
}

class Post {
  final String id;
  final String user;
  final String content;
  int likes;
  bool isLiked;
  List<Comment> comments;

  Post({
    required this.id,
    required this.user,
    required this.content,
    this.likes = 0,
    this.isLiked = false,
    List<Comment>? comments,
  }) : comments = comments ?? [];
}
