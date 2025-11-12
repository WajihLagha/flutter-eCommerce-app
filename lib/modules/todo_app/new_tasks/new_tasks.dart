// ignore_for_file: prefer_const_constructors

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/shared/cupid/cupid.dart';
import 'package:flutter_projects/shared/cupid/states.dart';

import '../../../shared/components/components.dart';

class NewTasks extends StatelessWidget {
  const NewTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubid, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return
          ConditionalBuilder(
            condition: AppCubid.get(context).newTasks.isNotEmpty,
            builder: (context) => ListView.separated(
                itemBuilder: (context, index)
                => buildTaskItem(AppCubid.get(context).newTasks[index], context),
                separatorBuilder: (context, index) => Padding(
                  padding: const EdgeInsetsDirectional.only(start: 20),
                  child: Container(
                    color: Colors.grey[300],
                    height: 1,
                    width: double.infinity,
                  ),
                ),
                itemCount:AppCubid.get(context).newTasks.length),
            fallback: (context) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.list,
                      size: 100,
                      color: Colors.black12,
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
