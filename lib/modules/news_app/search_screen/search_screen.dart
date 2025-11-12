// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_cubit.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_states.dart';
import 'package:flutter_projects/shared/components/components.dart';

class SearchScreen extends StatelessWidget {

  SearchScreen({super.key});

  var searchController = TextEditingController() ;


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates> (
      listener: (context, state) {

      },
      builder: (context, state) {
        List<dynamic> search = NewsCubit.get(context).searchList;
        return Scaffold(
          appBar: AppBar(),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: defaultInputField(
                  controler: searchController,
                  keybord: TextInputType.text,
                  prefix: Icons.manage_search_outlined,
                  text: "Search",
                  prefixColor: Colors.teal,
                  onChange: (value){
                    NewsCubit.get(context).search(value);
                  }
                ),
              ),
              Expanded(
                  child: buildNewsCnditional(search, context, isSearch: true),
              ),
            ],
          ),
        );
      },
    );
  }
}
