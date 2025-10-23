import 'package:douglas_aplcation/services/database_helper.dart';
import 'package:flutter/material.dart';
import '../models/post.dart';

class AddPost extends StatefulWidget {
  final Post? post;

  const AddPost({super.key, this.post});

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _postTitleController = TextEditingController();
  final TextEditingController _postTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.post != null) {
      _postTitleController.text = widget.post!.title;
      _postTextController.text = widget.post!.text;
    }
  }

  @override
  void dispose() {
    _postTitleController.dispose();
    _postTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.post != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Post' : 'Novo Post'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.surface,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _postTitleController,
                decoration: const InputDecoration(labelText: 'Título:'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Entre com o título do seu post';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _postTextController,
                decoration: const InputDecoration(labelText: 'Texto:'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Entre com o texto do seu post';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    if (isEditing) {
                      widget.post!.title = _postTitleController.text;
                      widget.post!.text = _postTextController.text;

                      await DatabaseHelper.instance.updatePost(widget.post!);
                      if (!context.mounted) return;
                      Navigator.pop(context, widget.post);
                    } else {
                      Post newPost = Post(
                        title: _postTitleController.text,
                        text: _postTextController.text,
                      );
                      int id = await DatabaseHelper.instance.add(newPost);
                      newPost.id = id;
                      if (!context.mounted) return;
                      Navigator.pop(context, newPost);
                    }
                  }
                },
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
