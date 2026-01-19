import 'package:api/widget/app_error.dart';
import 'package:api/widget/app_loading.dart';
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../service/post_api.dart';

class PostDetailPage extends StatefulWidget {
  final int id;

  const PostDetailPage({super.key, required this.id});

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  late Future<Post> _futurePostDetail;

  @override
  void initState() {
    super.initState();
    _futurePostDetail = PostApi.fetchPostDetail(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Post #${widget.id}')),
      body: FutureBuilder<Post>(
        future: _futurePostDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const AppLoading();
          }
          if (snapshot.hasError) {
            return AppError(error: snapshot.error!);
          }

          final post = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(post.title, style: Theme.of(context).textTheme.titleLarge),
                SizedBox(height: 10),
                Text(post.body),
              ],
            ),
          );
        },
      ),
    );
  }
}
