import 'package:api/models/post.dart';
import 'package:api/pages/post_detail_page.dart';
import 'package:api/service/post_api.dart';
import 'package:api/widget/app_error.dart';
import 'package:api/widget/app_loading.dart';
import 'package:flutter/material.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<ListPage> {
  late Future<List<Post>> _futurePosts;

  @override
  void initState() {
    super.initState();
    _futurePosts = PostApi.fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Fetchdapi",
          style: TextStyle(color: const Color.fromARGB(255, 24, 10, 130)),
          textAlign: TextAlign.center,
        ),
        backgroundColor: const Color.fromARGB(255, 186, 255, 192),
      ),
      body: FutureBuilder<List<Post>>(
        future: _futurePosts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const AppLoading();
          }
          if (snapshot.hasError) {
            return AppError(
              error: snapshot.error!,
              onRetry: () {
                setState(() {
                  _futurePosts = PostApi.fetchPosts();
                });
              },
            );
          }

          final posts = snapshot.data ?? [];
          return ListView.separated(
            itemCount: posts.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(posts[index].title),
                  subtitle: Text('Post # ${posts[index].id}'),
                  onTap: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) =>
                            PostDetailPage(id: posts[index].id),
                      ),
                    ),
                  },
                ),
              );
            },
          );
        },
      ),
      // ส่วนปุ่ม Action
    );
  }
}
