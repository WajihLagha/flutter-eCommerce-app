// ignore_for_file: prefer_const_constructors, avoid_print

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/cupid/cupid.dart';
import 'package:flutter_projects/shared/cupid/states.dart';
import 'package:intl/intl.dart';


class HomeLayout extends StatelessWidget {

  var scaffoldKey = GlobalKey<ScaffoldState>();
  late var formKey = GlobalKey<FormState>();
  var titleController = TextEditingController();
  var timeController = TextEditingController();
  var dateController = TextEditingController();

  HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AppCubid()..createDataBase(),
      child: BlocConsumer<AppCubid, AppStates>(
          listener: (BuildContext context, AppStates state) =>
          {
            if (state is AppInsertDatabaseState){
              Navigator.pop(context)
            }
          },
          builder: (BuildContext context, AppStates state) {
            AppCubid cupid = AppCubid.get(context);
            return Scaffold(
              key: scaffoldKey,
              appBar: AppBar(
                title: Text(
                  cupid.texts[cupid.curentIndex],
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              floatingActionButton: FloatingActionButton(
                elevation: 15.0,
                child: Icon(
                  cupid.iconSheet,
                ),
                onPressed: () {
                  if (cupid.sheetOpen) {
                    if (formKey.currentState!.validate()) {
                      cupid.insertTable(
                        title: titleController.text,
                        date: dateController.text,
                        time: timeController.text,
                      ).then((value) {
                        cupid.changeSheet(
                            isOpen: false,
                            icon: Icons.edit);
                      });
                    }
                  } else {
                    scaffoldKey.currentState
                        ?.showBottomSheet(
                          (context) => Container(
                            padding: EdgeInsets.all(
                              16.0,
                            ),
                            child: Form(
                              key: formKey,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  defaultInputField(
                                    controler: titleController,
                                    keybord: TextInputType.text,
                                    prefix: Icons.title_outlined,
                                    text: "Title",
                                  ),
                                  SizedBox(
                                    height: 15.0,
                                  ),
                                  defaultInputField(
                                    controler: timeController,
                                    keybord: TextInputType.datetime,
                                    prefix: Icons.watch_later_outlined,
                                    text: "Time",
                                    onTap: () {
                                      showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.now(),
                                      ).then((value) {
                                        timeController.text =
                                            value!.format(context).toString();
                                      });
                                    },
                                  ),
                                  SizedBox(
                                    height: 15.0,
                                  ),
                                  defaultInputField(
                                    controler: dateController,
                                    keybord: TextInputType.datetime,
                                    prefix: Icons.calendar_month_outlined,
                                    text: "Date",
                                    onTap: () {
                                      showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime.now(),
                                        lastDate: DateTime(2026),
                                      ).then((value) {
                                        dateController.text =
                                            DateFormat.yMMMd().format(value!);
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .closed
                        .then((value) {
                      cupid.changeSheet(isOpen: false, icon:  Icons.edit);
                    });
                    cupid.changeSheet(isOpen: true, icon: Icons.add);
                  }
                },
              ),
              bottomNavigationBar: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                onTap: (index) {
                  cupid.changeIndex(index);
                },
                items: [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.menu),
                    label: "Tasks",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.check_circle_outline_rounded),
                    label: "Done",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.archive_outlined),
                    label: "Archived",
                  ),
                ],
                currentIndex: cupid.curentIndex,
              ),
              body: ConditionalBuilder(
                builder: (context) => cupid.screens[cupid.curentIndex],
                condition: true,
                fallback: (context) =>
                    Center(child: CircularProgressIndicator()),
              ),
            );
          }),
    );
  }

  // void createDataBase() async {
  //   database = await openDatabase(
  //     "todo.db",
  //     version: 1,
  //     onCreate: (database, version) {
  //       print("database created");
  //       database
  //           .execute(
  //               "CREATE TABLE tasks(id INTEGER PRIMARY KEY, title  TEXT, date TEXT, time TEXT, status TEXT) ")
  //           .then((value) {
  //         print("table");
  //       }).catchError((error) {
  //         print("error: ${error.toString()}");
  //       });
  //     },
  //     onOpen: (database) {
  //       getdataDb(database).then((value) {
  //         newTasks = value;
  //       });
  //       print("database opened");
  //     },
  //   );
  // }
  //
  // Future insertTable({
  //   required String title,
  //   required String date,
  //   required String time,
  // }) async {
  //   return await database.transaction((txn) => txn
  //           .rawInsert(
  //               'INSERT INTO tasks (title, time, date, status) VALUES ("$title","$time","$date","New")')
  //           .then((value) {
  //         print("$value inserted successfully");
  //       }).catchError((error) {
  //         print("Error: ${error.toString()}");
  //       }));
  // }
  //
  // Future<List<Map>> getdataDb(database) async {
  //   return await database.rawQuery("Select * from tasks");
  // }
}
