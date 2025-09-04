import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:notes_app/core/hive_keys.dart';
import 'package:notes_app/data/models/note_model.dart';
import 'package:notes_app/presentation/screens/home_screen.dart';
import 'package:notes_app/providers/note_provider.dart';
import 'package:provider/provider.dart';

import 'core/constant.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(HiveKeys.noteBox);
  
  runApp(
    ChangeNotifierProvider(create: (_) => NoteProvider(),
    child: const MyApp(),)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appTitle,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

