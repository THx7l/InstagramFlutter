import 'package:flutter/material.dart';
import '../models/story.dart';

class AddStory extends StatefulWidget {
  final Story? story;

  const AddStory({super.key, this.story});

  @override
  State<AddStory> createState() => _AddStoryState();
}

class _AddStoryState extends State<AddStory> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _autorController = TextEditingController();
  final TextEditingController _textoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.story != null) {
      _autorController.text = widget.story!.autor;
      _textoController.text = widget.story!.texto;
    }
  }

  @override
  void dispose() {
    _autorController.dispose();
    _textoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.story != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Story' : 'Nova Story'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.surface,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _autorController,
                decoration: const InputDecoration(label: Text('Autor')),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Digite o nome do autor';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _textoController,
                decoration: const InputDecoration(
                  label: Text('Texto da story'),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Digite o texto da story';
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (isEditing) {
                      final updatedStory = Story(
                        autor: _autorController.text,
                        texto: _textoController.text,
                      );
                      Navigator.pop(context, updatedStory);
                    } else {
                      Navigator.pop(
                        context,
                        Story(
                          autor: _autorController.text,
                          texto: _textoController.text,
                        ),
                      );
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
