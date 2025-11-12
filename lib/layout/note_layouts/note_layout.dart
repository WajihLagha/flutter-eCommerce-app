// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/cupit_note/cupit_note.dart';
import 'package:flutter_projects/shared/cupit_note/states_note.dart';

class NoteLayout extends StatelessWidget {
  var keyScaffold = GlobalKey<ScaffoldState>();
  var keyForm = GlobalKey<FormState>();
  var titleController = TextEditingController();
  var bodyController = TextEditingController();

  NoteLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CubitNote()..createNoteDataBase(),
      child: BlocConsumer<CubitNote, NoteStates>(
        listener: (context, state) {
          if (state is NoteInsertDatabaseState){
            Navigator.pop(context);
            titleController.text = "";
            bodyController.text = "";
          }
        },
        builder: (context, state) {
          CubitNote cubit = CubitNote.get(context);
          return Scaffold(
            key: keyScaffold,
            appBar: AppBar(
              backgroundColor: Colors.brown,
              leading: Icon(
                Icons.note,
              ),
              title: Text(
                cubit.titles[cubit.curIndex],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
              actions: [
                IconButton(
                    onPressed: (){},
                    icon: Icon(
                        Icons.add_alert_outlined,
                      color: Colors.white70,
                    ),
                ),
                IconButton(
                    onPressed: (){},
                    icon: Icon(
                        Icons.account_circle_outlined,
                      color: Colors.white70,
                    ),
                ),

              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              elevation: 15,
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.note_add,
                  ),
                  label: "New",
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.archive_sharp,
                  ),
                  label: "Archived",
                ),
              ],
              onTap: (index) {
                cubit.changeTitle(index);
              },
              currentIndex: cubit.curIndex,
            ),
            floatingActionButton: FloatingActionButton(
              elevation: 16,
              child: Icon(
                cubit.sheetIcon,
              ),
              onPressed: () {
                if (cubit.sheetOpen) {
                  if (keyForm.currentState!.validate()) {

                    cubit.insertToDatabase(
                      title: titleController.text,
                      body: bodyController.text,
                    );

                    cubit.changeSheet(false, Icons.edit_note);
                  }
                } else {
                  keyScaffold.currentState?.showBottomSheet(
                    (context) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SingleChildScrollView(
                        child: Form(
                          key: keyForm,
                          child: Column(
                            children: [
                              defaultInputField(
                                  controler: titleController,
                                  keybord: TextInputType.text,
                                  prefix: Icons.title,
                                  text: "Title"),
                              SizedBox(
                                height: 10,
                              ),
                              defaultInputField(
                                controler: bodyController,
                                keybord: TextInputType.multiline,
                                prefix: Icons.message_outlined,
                                text: "Body",
                                maxLine: null,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ).closed.then((value){
                    cubit.changeSheet(false, Icons.edit_note);
                  });
                  cubit.changeSheet(true, Icons.add);
                }
              },
            ),
            body: cubit.screens[cubit.curIndex],
          );
        },
      ),
    );
  }
}
