
import 'package:hive/hive.dart';
import 'package:notes_app/domain/entities/note.dart';

part 'note_model.g.dart';

@HiveType(typeId: 0)
class NoteModel extends HiveObject{
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String content;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
});

  Note toEntity() => Note(id: id, title: title, content: content);

  factory NoteModel.fromEntity(Note note){
    return NoteModel(id: note.id, title: note.title, content: note.content);
  }

}