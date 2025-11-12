// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_cubit.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/cubit.dart';
import 'package:flutter_projects/layout/shop_layouts/shop_layouts.dart';
import 'package:flutter_projects/modules/shop_app/on_bording_screen/on_bording_screen.dart';
import 'package:flutter_projects/modules/shop_app/shop_login/shop_login_screen.dart';
import 'package:flutter_projects/shared/bloc_observor.dart';
import 'package:flutter_projects/shared/components/constants.dart';
import 'package:flutter_projects/shared/mainCubit/cubit.dart';
import 'package:flutter_projects/shared/mainCubit/states.dart';
import 'package:flutter_projects/shared/network/local/cache_healper.dart';
import 'package:flutter_projects/shared/network/remote/dio_helper.dart';
import 'package:flutter_projects/shared/styles/theme_style.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = MyBlocObserver();
  DioHealper.inti();
  await CacheHealper.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  late Widget startWidget;

  bool onBording = CacheHealper.getData("onBording") ?? false;
  token = CacheHealper.getData("token") ?? "";
  print(token);

  if(onBording){
    if(token != ""){
      startWidget = ShopLayouts();
    }else{
      startWidget = ShopLoginScreen();
    }
  }else{
    startWidget = OnBordingScreen();
  }

  runApp(MyApp(startWidget));
}

class MyApp extends StatelessWidget {

  final Widget startWidget;

  const MyApp(this.startWidget, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => NewsCubit()
            ..getBusinessDate()
            ..getSportsDate()
            ..getScienceDate(),
        ),
        BlocProvider(create: (context) => MainCubit()..loudTheme()),
        BlocProvider(create: (context) => ShopCubit()
          ..getHomeData()
          ..getCategories()
          ..getFavouritesData()
          ..getProfileData(),
        ),
      ],
      child: BlocConsumer<MainCubit, MainStates>(
        listener: (context, state) {},
        builder: (context, state) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: lightTheme(),
          darkTheme: darkTheme(),
          themeMode:
              MainCubit.get(context).isLight ? ThemeMode.light : ThemeMode.dark,
          home: startWidget,
        ),
      ),
    );
  }
}
