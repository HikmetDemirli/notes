import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/api_service.dart';
import 'note_form.dart';

class NoteListScreen extends StatefulWidget {
  const NoteListScreen({super.key});

  @override
  _NoteListScreenState createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  final ApiService apiService = ApiService();
  late Future<List<Note>> futureNotes;

  @override
  void initState() {
    super.initState();
    futureNotes = apiService.fetchNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notlar')),
      body: FutureBuilder<List<Note>>(
        future: futureNotes,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final note = snapshot.data![index];
                return ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.content),
                  onTap: () async {
                    final updatedNote = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteFormScreen(note: note),
                      ),
                    );
                    if (updatedNote != null) {
                      setState(() {
                        futureNotes = apiService.fetchNotes();
                      });
                    }
                  },
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      await apiService.deleteNote(note.id!);
                      setState(() {
                        futureNotes = apiService.fetchNotes();
                      });
                    },
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Hata: ${snapshot.error}'));
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newNote = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NoteFormScreen()),
          );
          if (newNote != null) {
            setState(() {
              futureNotes = apiService.fetchNotes();
            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}