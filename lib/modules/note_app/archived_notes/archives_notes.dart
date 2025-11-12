// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/cupit_note/cupit_note.dart';
import 'package:flutter_projects/shared/cupit_note/states_note.dart';

class ArchiveNotes extends StatelessWidget{
  const ArchiveNotes({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CubitNote, NoteStates>(
      listener: (context, state) {

      },
      builder: (context, state)
      => ConditionalBuilder(
          condition: CubitNote.get(context).archiveNotes.isNotEmpty,
          builder: (context) => ListView.separated(
              itemBuilder: (context, index)
              => buildNoteItem(CubitNote.get(context).archiveNotes[index], context),
              separatorBuilder: (context, index) =>
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 1,
                      color: Colors.black12,
                    ),
                  ),
              itemCount: CubitNote.get(context).archiveNotes.length),
          fallback: (context) =>
              Container(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.menu,
                        color: Colors.grey[300],
                        size: 120,
                      ),
                      SizedBox(height: 5,),
                      Text(
                        "\"No archive Notes Found, e7chem ou zid ka3bet !!!\"",
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              )
      ),
    );
  }

}