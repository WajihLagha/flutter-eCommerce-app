// ignore_for_file: prefer_const_constructors


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_cubit.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_states.dart';
import 'package:flutter_projects/shared/components/components.dart';

class BusinessScreen extends StatelessWidget {
  const BusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {
      },
      builder: (context, state) {

        List<dynamic> list = NewsCubit.get(context).businessNews;
        return buildNewsCnditional(list, context);
      },
    );
  }
}
