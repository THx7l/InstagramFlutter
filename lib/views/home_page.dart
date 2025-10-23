import 'package:douglas_aplcation/services/database_helper.dart';
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../models/story.dart';
import 'add_post.dart';
import 'add_story.dart';
import '../story_item.dart';
import '../post_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Story> _stories = [

  ];

  void deletePost(Post post) async {
    await DatabaseHelper.instance.removePost(post.id!);
    setState(() {});
  }

  void editPost(Post post) async {
    final result = await Navigator.push<Post>(
      context,
      MaterialPageRoute(builder: (context) => AddPost(post: post)),
    );

    if (result != null) {
      setState(() {});
    }
  }

  void addStory() async {
    final result = await Navigator.push<Story>(
      context,
      MaterialPageRoute(builder: (context) => const AddStory()),
    );

    if (result != null) {
      setState(() {
        _stories.add(result);
      });
    }
  }

  void editStory(Story story) async {
    final result = await Navigator.push<Story>(
      context,
      MaterialPageRoute(builder: (context) => AddStory(story: story)),
    );

    if (result != null) {
      setState(() {
        final index = _stories.indexOf(story);
        if (index != -1) _stories[index] = result;
      });
    }
  }

  void deleteStory(Story story) {
    setState(() {
      _stories.remove(story);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Instagram'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.surface,
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _stories.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return GestureDetector(
                    onTap: addStory,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              const CircleAvatar(
                                radius: 40,
                                backgroundColor: Colors.grey,
                                child: Icon(
                                  Icons.person,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.blue,
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          const Text("Você"),
                        ],
                      ),
                    ),
                  );
                } else {
                  final story = _stories[index - 1];
                  return GestureDetector(
                    onLongPress: () => deleteStory(story),
                    onTap: () => editStory(story),
                    child: StoryItem(story: story),
                  );
                }
              },
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Post>>(
              future: DatabaseHelper.instance.getPosts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Erro: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text('Você ainda não fez nenhum post'),
                  );
                }

                final posts = snapshot.data!;
                return ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final currentPost = posts[index];
                    return PostItem(
                      post: currentPost,
                      onDelete: deletePost,
                      onEdit: () => editPost(currentPost),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push<Post>(
            context,
            MaterialPageRoute(builder: (context) => const AddPost()),
          );

          if (result != null) {
            setState(() {}); 
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
