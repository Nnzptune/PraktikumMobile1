import 'package:flutter/material.dart';
import 'package:praktikum/models/posts.dart';
import 'package:praktikum/services/postApi.dart';
import 'package:praktikum/navigationBar.dart';

class PostForm extends StatefulWidget {
  final Post? post; // Jika null berarti create, jika ada berarti update
  const PostForm({super.key, this.post});

  @override
  State<PostForm> createState() => _PostFormState();
}

class _PostFormState extends State<PostForm> {
  final _formKey = GlobalKey<FormState>();

  // Menggunakan nama variabel yang sama persis dengan di gambar
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  final PostApi postApi = PostApi(); // Asumsi PostApi adalah class dari api.dart
  bool _isSaving = false; // Menggunakan _isSaving sesuai gambar

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller seperti di gambar
    // Jika mode edit, isi form dengan data existing
    if (widget.post != null) {
      _titleController = TextEditingController(text: widget.post!.title);
      _bodyController = TextEditingController(text: widget.post!.body);
    } else {
      _titleController = TextEditingController();
      _bodyController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  // Fungsi _savePost() yang disesuaikan dengan gambar
  Future<void> _savePost() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true; // Set _isSaving menjadi true
    });

    try {
      final post = Post(
        id: widget.post?.id ?? 0, // Tidak digunakan untuk create
        title: _titleController.text,
        body: _bodyController.text,
        // userId tidak di set di gambar, biarkan default atau null
      );

      print('Attempting to save post: ${post.toJson()}');

      if (widget.post == null) {
        // Create new post
        print('Creating new post...');
        await postApi.createPost(post);
        print('Post created successfully!');
      } else {
        // Updating existing post
        print('Updating post with ID: ${post.id}');
        await postApi.updatePost(post);
        print('Post updated successfully!');
      }

      // Navigasi kembali ke MainNavigator dan set ke Posts tab (index 2)
      print('Navigating back to MainNavigator with Posts tab...');
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<dynamic>(
          builder: (context) => const MainNavigator(initialIndex: 2),
        ),
        (Route<dynamic> route) => false,
      );
      print('Navigation completed');

    } catch (e) {
      print('Error in savePost: $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      // Pastikan setState dipanggil terlepas dari hasil try/catch
      setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: Text yang menggunakan widget.post
        title: Text(widget.post == null ? 'Add Post' : 'Edit Post'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding 16.0
        child: Form(
          key: _formKey, // Menggunakan _formKey
          child: Column(
            children: [
              // Title TextFormField
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16), // SizedBox(height: 16)

              // Body TextFormField
              TextFormField(
                controller: _bodyController,
                decoration: const InputDecoration(labelText: 'Body'),
                maxLines: 5, // maxLines: 5
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a body';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32), // SizedBox(height: 32)

              // Submit button
              _isSaving
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _savePost,
                      child: Text(widget.post == null ? 'Create' : 'Update'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}