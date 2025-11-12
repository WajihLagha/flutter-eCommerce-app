// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_states.dart';


import '../../../modules/news_app/business_screen/business_screen.dart';
import '../../../modules/news_app/science_screen/science_screen.dart';
import '../../../modules/news_app/sports_screen/sports_screen.dart';
import '../../../shared/network/remote/dio_helper.dart';

class NewsCubit extends Cubit<NewsStates>{

  NewsCubit() : super(NewsInitialState());

  static NewsCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<BottomNavigationBarItem> buttomList = [
    BottomNavigationBarItem(
        icon: Icon(
          Icons.business_center_outlined,
        ),
      label: "Business",
    ),
    BottomNavigationBarItem(
        icon: Icon(
          Icons.sports_soccer,
        ),
      label: "Sports",
    ),
    BottomNavigationBarItem(
        icon: Icon(
          Icons.laptop_mac_outlined,
        ),
      label: "Technology",
    ),
  ];

  List<Widget> screenList = [
    BusinessScreen(),
    SportsScreen(),
    ScienceScreen(),
  ];

  void changeBottomNav(index) {
    currentIndex = index;
    if (index == 1){
      getSportsDate();
    }
    if (index == 2){
      getScienceDate();
    }
    emit(NewsChangeButtonNavBar());
  }

  List<dynamic> businessNews = [];

  void getBusinessDate(){
    emit(NewsLodingState());
    if (businessNews.isEmpty){
      DioHealper.getData(
        url: "v2/top-headlines",
        query: {
          "country" : "us",
          "category" : "business",
          "apiKey" : "ffa77e76a2404a1d9951bd4410891f52"
        },
      ).then((value){
        businessNews = value.data["articles"];
        emit(NewsBusinessSuccessState());
      }).catchError((error){
        emit(NewsBusinessErrorState(error));
      });
    } else{
      emit(NewsBusinessSuccessState());
    }

  }

  List<dynamic> sportsNews = [];

  void getSportsDate(){
    emit(NewsSportsLodingState());
    if (sportsNews.isEmpty) {
      DioHealper.getData(
        url: "v2/top-headlines",
        query: {
          "country" : "us",
          "category" : "sports",
          "apiKey" : "ffa77e76a2404a1d9951bd4410891f52"
        },
      ).then((value){
        sportsNews = value.data["articles"];
        emit(NewsSportsSuccessState());
      }).catchError((error){
        print(error.toString());
        emit(NewsSportsErrorState(error));
      });
    }else{
      emit(NewsSienceSuccessState());
    }

  }

  List<dynamic> scienceNews = [];

  void getScienceDate(){
    emit(NewsSienceLodingState());

    if (scienceNews.isEmpty){
      DioHealper.getData(
        url: "v2/top-headlines",
        query: {
          "country" : "us",
          "category" : "technology",
          "apiKey" : "ffa77e76a2404a1d9951bd4410891f52"
        },
      ).then((value){
        scienceNews = value.data["articles"];
        emit(NewsSienceSuccessState());
      }).catchError((error){
        print(error.toString());
        emit(NewsSienceErrorState(error));
      });
    } else {
      emit(NewsSienceSuccessState());
    }

  }

  List<dynamic> searchList = [];

  void search(String chaine){

    emit(NewsSearchLodingState());

    DioHealper.getData(
      url: "v2/everything",
      query: {
        "q" : chaine,
        "apiKey" : "ffa77e76a2404a1d9951bd4410891f52"
      },
    ).then((value){
      searchList = value.data["articles"];
      print(searchList);
      emit(NewsSearchSuccessState());
    }).catchError((error){
      print(error.toString());
      emit(NewsSearchErrorState(error));
    });

  }

}