import 'package:hive/hive.dart';
import 'package:notes_using_hive/note.dart';

class HiveService {
  static const String boxName = "notesBox";

  static Box<Note> getBox() {
    return Hive.box<Note>(boxName);
  }

  static Future<void> addNote(Note note) async {
    await getBox().add(note);
  }

  static Future<void> updateNote(int index, Note note) async {
    await getBox().putAt(index, note);
  }

  static Future<void> deleteNote(int index) async {
    await getBox().deleteAt(index);
  }
}
