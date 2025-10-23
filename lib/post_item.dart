import 'package:flutter/material.dart';
import 'package:douglas_aplcation/services/database_helper.dart'; // ✅ Import necessário para atualizar o banco
import 'models/post.dart';

class PostItem extends StatefulWidget {
  final Post post;
  final Function(Post) onDelete;
  final Function() onEdit;

  const PostItem({
    super.key,
    required this.post,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<PostItem> createState() => _PostItemState();
}

class _PostItemState extends State<PostItem> {
  // Função para alternar o like e salvar no banco
  Future<void> _toggleLike() async {
    // Alterna o estado de curtido localmente
    widget.post.toggleLike();

    // Atualiza o banco de dados com o novo valor de "liked"
    await DatabaseHelper.instance.updatePost(widget.post);

    // Atualiza a interface visual
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListTile(
        // ✅ Ícone de curtida que agora também salva no banco
        leading: IconButton(
          onPressed: _toggleLike, // Chama a função acima
          icon: widget.post.liked
              ? const Icon(Icons.favorite, color: Colors.red)
              : const Icon(Icons.favorite_border),
        ),

        // Título e texto do post
        title: Text(widget.post.title),
        subtitle: Text(widget.post.text),

        tileColor: Theme.of(context).colorScheme.primaryContainer,
        contentPadding: const EdgeInsets.all(5),

        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),

        // Botões de editar e deletar
        trailing: Wrap(
          spacing: 5,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: widget.onEdit,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                widget.onDelete(widget.post);
              },
            ),
          ],
        ),
      ),
    );
  }
}
