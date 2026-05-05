import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = await initializeDatabase();
  runApp(MyApp(database: database));
}

Future<Database> initializeDatabase() async {
  // Define the path to the database
  String path = join(await getDatabasesPath(), 'hesabna.db');
  // Open the database and store the reference
  return await openDatabase(
    path,
    onCreate: (db, version) {
      // Create tables on database creation
      return db.execute('''
        CREATE TABLE users (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          email TEXT
        )
      ''');
    },
    version: 1,
  );
}

class MyApp extends StatelessWidget {
  final Database database;

  MyApp({required this.database});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hesabna',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text('Hesabna App'),
        ),
        body: Center(
          child: Text('Welcome to Hesabna!'),
        ),
      ),
    );
  }
}