// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_cubit.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_states.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/mainCubit/cubit.dart';
import 'package:icon_broken/icon_broken.dart';

import '../../modules/news_app/search_screen/search_screen.dart';

class NewsLayout extends StatelessWidget {
  const NewsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
        listener: (context, state) {},
        builder: (context, state) {
          NewsCubit cubit = NewsCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text(
                "News App",
              ),
              actions: [
                IconButton(
                    onPressed: (){
                      navigateTo(context, SearchScreen());
                    },
                    icon: Icon(
                      IconBroken.Search,
                    )
                ),
                IconButton(
                    onPressed: (){

                    },
                    icon: Icon(
                      IconBroken.Setting,
                    )),
                IconButton(
                    onPressed: (){
                      MainCubit.get(context).changeTheme();
                    },
                    icon: Icon(
                      MainCubit.get(context).isLight ? Icons.brightness_2_outlined : Icons.brightness_low,
                    )),
              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              items: cubit.buttomList,
              currentIndex: cubit.currentIndex,
              onTap: (value) {
                cubit.changeBottomNav(value);
              },
            ),
            body: cubit.screenList[cubit.currentIndex],
          );
        });
  }
}
