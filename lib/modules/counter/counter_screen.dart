// ignore_for_file: prefer_const_constructors, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/modules/counter/cupid/counter_cubit.dart';
import 'package:flutter_projects/modules/counter/cupid/counter_states.dart';

class CounterScreen extends StatelessWidget {

  CounterScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: BlocConsumer<CounterCubit,CounterStates >(
        listener: (context, state)
        {
          
        },
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            titleSpacing: 50.0,
            title: Text(
              "Counter",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
          body: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: (){
                    CounterCubit.get(context).minus();
                  },
                  child: Text(
                    "Minus",
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                  ),
                  child: Text(
                    "${CounterCubit.get(context).counter}",
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: (){
                    CounterCubit.get(context).plus();
                  },
                  child: Text(
                    "Plus",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
