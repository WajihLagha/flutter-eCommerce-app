// ignore_for_file: prefer_const_constructors, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/shared/cupit_note/states_note.dart';
import 'package:sqflite/sqflite.dart';

import '../../modules/note_app/archived_notes/archives_notes.dart';
import '../../modules/note_app/new_notes/new_notes.dart';

class CubitNote extends Cubit<NoteStates>{

  CubitNote() : super(NoteInitialState());

  int maxline = 2;

  int curIndex = 0;
  bool sheetOpen = false;
  IconData sheetIcon = Icons.edit_note ;

  late Database db;
  List<Map> newNotes = [];
  List<Map> archiveNotes = [];

  List<String> titles = [
    "New Notes",
    "Archive Notes"
  ];

  List<Widget> screens = [
    NewNotes(),
    ArchiveNotes(),
  ];

  static CubitNote get(context) => BlocProvider.of(context);

  void changeLine(int x){
    maxline = x;
    emit(NoteChangeLineState());
  }

  void changeTitle(int index){
    curIndex = index;
    emit(NoteChangetitleState());
  }

  void changeSheet(bool open, IconData sheetIcon){
    sheetOpen = open;
    this.sheetIcon = sheetIcon;
    emit(NoteSheetOpenState());
  }

  void createNoteDataBase() {
    openDatabase(
      "note.db",
      version: 1,
      onCreate: (database, version) {
        print("database created");
        database
            .execute(
            "CREATE TABLE notes(id INTEGER PRIMARY KEY, title  TEXT, body varchar(100), status TEXT) ")
            .then((value) {
          print("table created");
        }).catchError((error) {
          print("error: ${error.toString()}");
        });
      },
      onOpen: (database) {
        getNoteData(database);
        print("database opened");
      },
    ).then((value) {
      db = value;
      emit(NoteCreateDatabaseState());
    });
  }

  void insertToDatabase({
    required String title,
    required String body,
  })async {
    return await db.transaction((txn) => txn
        .rawInsert(
        'INSERT INTO notes (title, body, status) VALUES ("$title","$body","new")')
        .then((value) {
      print("$value inserted successfully");
      emit(NoteInsertDatabaseState());
      getNoteData(db);
    }).catchError((error) {
      print("Error: ${error.toString()}");
    }));
  }

  void getNoteData(Database db){
    newNotes = [];
    archiveNotes = [];

    db.rawQuery("select * from notes").then((value){
      for (var element in value) {
        if (element['status'] == "new"){
          newNotes.add(element);
        }
        if (element['status'] == "archive"){
          archiveNotes.add(element);
        }
        emit(NoteGetDatabaseState());
      }
    });

  }

  void updateNoteDatabase({
    required status,
    required id,
  }) {
    db.rawUpdate('UPDATE notes SET status = ? WHERE id = ?',
        ['$status', id]).then((value) {
      emit(NoteUpdateDatabaseState());
      getNoteData(db);
    });
  }

  void deleteNoteDatabase({
    required id,
  }) {
    db.rawDelete(
        'DELETE FROM notes WHERE id = ?', [id]).then((value) {
      emit(NoteDeleteDatabaseState());
      getNoteData(db);
    });
  }

}