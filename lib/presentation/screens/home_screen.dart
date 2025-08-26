import 'package:flutter/material.dart';
import 'package:notes_app/data/models/note_model.dart';
import 'package:notes_app/presentation/screens/add_note_screen.dart';
import 'package:notes_app/presentation/screens/edit_note_screen.dart';
import 'package:notes_app/presentation/widgets/note_tile.dart';
import 'package:notes_app/providers/note_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NoteProvider>(context);
    final notes = provider.notes.where(
        (note) => note.title.toLowerCase().contains(query.toLowerCase()) ||
        note.content.toLowerCase().contains(query.toLowerCase())
    ).toList();
    
    return Scaffold(
      appBar: AppBar(title: Text("My Notes"),),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Padding(padding: EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search notes..",
                  prefixIcon: Icon(Icons.search)
                ),
                onChanged: (val){
                  setState(() {
                    query = val;
                  });
                },
              ),
            ),
            Expanded(child: notes.isEmpty
            ? Center(child: Text("No notes yet"))
            : ListView.builder(itemCount: notes.length ,
            itemBuilder: (cxt, i){
              final note = notes[i];
              return NoteTile(note: note, onTap: () {
                Navigator.push(context,
                MaterialPageRoute(builder: (_) => EditNoteScreen(note: note)));
              },
              );
            },)
            )
          ],
        ),
      ) ,
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddNoteScreen()),
            );
      }),
    );
  }
}
