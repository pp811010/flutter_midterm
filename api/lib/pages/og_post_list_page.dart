import 'package:api/models/post.dart';
import 'package:api/pages/post_detail_page.dart';
import 'package:api/service/post_api.dart';
import 'package:api/widget/app_error.dart';
import 'package:api/widget/app_loading.dart';
import 'package:flutter/material.dart';

class PostListPage extends StatefulWidget {
  const PostListPage({super.key});

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {
  late Future<List<Post>> _futurePosts;
  int myindex = 0;

  @override
  Future<void> initState() async {
    super.initState();
    _futurePosts =  PostApi.fetchPosts();
  }

  List<Widget> widgetList = const [Text("home"), Text("Mi")];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "Fetchdapi",
          style: TextStyle(color: Colors.white),
          textAlign: TextAlign.center,
        ),
        backgroundColor: Colors.black,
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
                setState(() async {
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
                  color: const Color.fromARGB(31, 166, 72, 65),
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
      persistentFooterButtons: [
        TextButton(onPressed: () {}, child: Text("Cancel")),
        ElevatedButton(onPressed: () {}, child: Text("Save")),
      ],
      persistentFooterAlignment: AlignmentDirectional.center,

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.yellow,
        onTap: (index) {
          setState(() {
            myindex = index;
          });
        },
        currentIndex: myindex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
            backgroundColor: Color.fromARGB(255, 54, 165, 244),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.museum),
            label: "Music",
            backgroundColor: Color.fromARGB(255, 92, 4, 20),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.new_label),
            label: "News",
            backgroundColor: Color.fromARGB(255, 241, 207, 205),
          ),
        ],
      ),
    );
  }
}