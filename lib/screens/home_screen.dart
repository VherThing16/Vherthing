
import 'package:flutter/material.dart';
import '../services/post_service.dart';
import '../models/post.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = TextEditingController();

  void createPost() {
    if (controller.text.isEmpty) return;
    PostService.addPost(controller.text);
    controller.clear();
    setState(() {});
  }

  void toggleLike(Post post) {
    PostService.likePost(post);
    setState(() {});
  }

  void addComment(Post post) {
    final commentController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Comment"),
        content: TextField(controller: commentController),
        actions: [
          TextButton(
            onPressed: () {
              PostService.addComment(post, commentController.text);
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text("Submit"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final posts = PostService.getPosts();

    return Scaffold(
      appBar: AppBar(title: const Text("Feed")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(controller: controller, decoration: const InputDecoration(hintText: "Post something...")),
                ),
                IconButton(icon: const Icon(Icons.send), onPressed: createPost)
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return Card(
                  child: ListTile(
                    title: Text(post.user),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post.content),
                        Text("Comments: ${post.comments.length}")
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(post.likes.toString()),
                        IconButton(
                          icon: Icon(post.isLiked ? Icons.favorite : Icons.favorite_border),
                          onPressed: () => toggleLike(post),
                        ),
                        IconButton(
                          icon: const Icon(Icons.comment),
                          onPressed: () => addComment(post),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
