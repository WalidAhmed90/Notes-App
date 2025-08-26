
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:notes_app/core/hive_keys.dart';
import 'package:notes_app/data/models/note_model.dart';

import '../domain/entities/note.dart';

class NoteProvider with ChangeNotifier {
  final Box<NoteModel> _noteBox = Hive.box<NoteModel>(HiveKeys.noteBox);

  List<Note> get notes =>
      _noteBox.values.map((noteModel) => noteModel.toEntity()).toList();

  void addNotes(Note note){
    final model = NoteModel.fromEntity(note);
    _noteBox.put(note.id, model);
    notifyListeners();
  }

  void updateNote(Note note){
    final model = NoteModel.fromEntity(note);
    _noteBox.put(note.id, model);
    notifyListeners();
  }

  void deleteNote(String id){
    _noteBox.delete(id);
    notifyListeners();
  }
}