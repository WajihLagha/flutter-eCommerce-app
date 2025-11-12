// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/shared/cupid/states.dart';
import 'package:sqflite/sqflite.dart';

import '../../modules/todo_app/archived_tasks/archived_tasks.dart';
import '../../modules/todo_app/done_tasks/done_tasks.dart';
import '../../modules/todo_app/new_tasks/new_tasks.dart';


class AppCubid extends Cubit<AppStates> {
  AppCubid() : super(AppInitialStates());

  int curentIndex = 0;
  late Database database;
  bool sheetOpen = false;
  late IconData iconSheet = Icons.edit;

  List<Map> newTasks = [];
  List<Map> doneTasks = [];
  List<Map> archiveTasks = [];

  List<Widget> screens = [
    const NewTasks(),
    const DoneTasks(),
    const ArchivedTasks(),
  ];

  List<String> texts = [
    "New Tasks",
    "Done Tasks",
    "Archived Tasks",
  ];

  static AppCubid get(context) => BlocProvider.of(context);

  void changeIndex(int index) {
    curentIndex = index;
    emit(AppChangeBarNavState());
  }

  void changeSheet({
    required bool isOpen,
    required IconData icon,
  }) {
    sheetOpen = isOpen;
    iconSheet = icon;
    emit(AppChangeSheetState());
  }

  void createDataBase() {
    openDatabase(
      "todo.db",
      version: 1,
      onCreate: (database, version) {
        print("database created");
        database
            .execute(
                "CREATE TABLE tasks(id INTEGER PRIMARY KEY, title  TEXT, date TEXT, time TEXT, status TEXT) ")
            .then((value) {
          print("table");
        }).catchError((error) {
          print("error: ${error.toString()}");
        });
      },
      onOpen: (database) {
        getdataDb(database);
        print("database opened");
      },
    ).then((value) {
      database = value;
      emit(AppCreateDatabaseState());
    });
  }

  Future insertTable({
    required String title,
    required String date,
    required String time,
  }) async {
    return await database.transaction((txn) => txn
            .rawInsert(
                'INSERT INTO tasks (title, time, date, status) VALUES ("$title","$time","$date","New")')
            .then((value) {
          print("$value inserted successfully");
          emit(AppInsertDatabaseState());
          getdataDb(database);
        }).catchError((error) {
          print("Error: ${error.toString()}");
        }));
  }

  void getdataDb(database) {
    newTasks = [];
    doneTasks = [];
    archiveTasks = [];

    database.rawQuery("Select * from tasks").then((value) {
      value.forEach((element) {
        if (element['status'] == "New") {
          newTasks.add(element);
        } else if (element['status'] == "Done") {
          doneTasks.add(element);
        } else {
          archiveTasks.add(element);
        }
      });
      print(newTasks);
      emit(AppGetDatabaseState());
    });
  }

  void updateDatabase({
    required status,
    required id,
  }) {
    database.rawUpdate('UPDATE tasks SET status = ? WHERE id = ?',
        ['$status', id]).then((value) {
      emit(AppUpdateDatabaseState());
      getdataDb(database);
    });
  }

  void deleteDatabase({
    required id,
  }) {
    database.rawDelete(
        'DELETE FROM tasks WHERE id = ?', [id]).then((value) {
      emit(AppDeleteDatabaseState());
      getdataDb(database);
    });
  }
}
