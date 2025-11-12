// ignore_for_file: prefer_const_constructors

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/components/components.dart';
import '../../../shared/cupid/cupid.dart';
import '../../../shared/cupid/states.dart';



class ArchivedTasks extends StatelessWidget {
  const ArchivedTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubid, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return
          ConditionalBuilder(
            condition: AppCubid.get(context).archiveTasks.isNotEmpty,
            builder: (context) => ListView.separated(
                itemBuilder: (context, index) => buildTaskItem(AppCubid.get(context).archiveTasks[index], context),
                separatorBuilder: (context, index) => Padding(
                  padding: const EdgeInsetsDirectional.only(start: 20),
                  child: Container(
                    color: Colors.grey[300],
                    height: 1,
                    width: double.infinity,
                  ),
                ),
                itemCount:AppCubid.get(context).archiveTasks.length),
            fallback: (context) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 100,
                      color: Colors.redAccent,
                    ),
                    SizedBox(height: 10,),
                    Text(
                      "No tasks found, Please add some",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),

                    ),
                  ],
                ),
              );
            },
          );
      },
    );
  }
}
