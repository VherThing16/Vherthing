
import '../models/post.dart';
import 'auth_service.dart';

class PostService {
  static final List<Post> _posts = [];

  static List<Post> getPosts() => _posts;

  static void addPost(String content) {
    final post = Post(
      id: DateTime.now().toString(),
      user: AuthService.currentUser ?? "Anonymous",
      content: content,
    );
    _posts.insert(0, post);
  }

  static void likePost(Post post) {
    post.isLiked = !post.isLiked;
    post.isLiked ? post.likes++ : post.likes--;
  }

  static void addComment(Post post, String text) {
    post.comments.add(Comment(AuthService.currentUser ?? "User", text));
  }
}
