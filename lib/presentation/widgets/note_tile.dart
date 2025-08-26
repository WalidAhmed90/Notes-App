
import 'package:flutter/material.dart';

import '../../domain/entities/note.dart';

class NoteTile extends StatelessWidget {

  final Note note;
  final VoidCallback onTap;

  const NoteTile({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        title: Text(note.title, style: TextStyle(fontWeight: FontWeight.bold),),
        subtitle: Text(note.content, maxLines: 2,overflow: TextOverflow.ellipsis,),
        onTap: onTap,
      ),
    );
  }
}
