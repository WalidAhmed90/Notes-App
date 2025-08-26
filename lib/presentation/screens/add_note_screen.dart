
import 'package:flutter/material.dart';
import 'package:notes_app/domain/entities/note.dart';
import 'package:notes_app/providers/note_provider.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {

  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  void _saveNote(){
    if(_titleController.text.isEmpty || _contentController.text.isEmpty) return;

    final note = Note(id: Uuid().v4(), title: _titleController.text, content: _contentController.text);

    Provider.of<NoteProvider>(context, listen: false).addNotes(note);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Note"),),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: _contentController,
              decoration: InputDecoration(labelText: "Content"),
              maxLines: 5,
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: _saveNote, child: Text("Save"))
          ],
        ),
      ),
    );
  }
}
