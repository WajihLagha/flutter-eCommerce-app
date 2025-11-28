// ignore_for_file: prefer_const_constructors

import 'dart:io';

import 'package:desktop_window/desktop_window.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/news_layouts/cubit/news_cubit.dart';
import 'package:flutter_projects/shared/bloc_observor.dart';
import 'package:flutter_projects/shared/mainCubit/cubit.dart';
import 'package:flutter_projects/shared/mainCubit/states.dart';
import 'package:flutter_projects/shared/network/local/cache_healper.dart';
import 'package:flutter_projects/shared/network/remote/dio_helper.dart';
import 'package:flutter_projects/shared/styles/theme_style.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'modules/native_code_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // ithakan platform ali 7ala windows ta3mel 7ad le size mta3 window
  if(Platform.isWindows) {
    await DesktopWindow.setMinWindowSize(Size(650, 650));
  }

  Bloc.observer = MyBlocObserver();
  DioHealper.inti();
  await CacheHealper.init();
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  // late Widget startWidget;
  //
  // bool onBording = CacheHealper.getData("onBording") ?? false;
  // token = CacheHealper.getData("token") ?? "";
  // print(token);
  //
  // if(onBording){
  //   if(token != ""){
  //     startWidget = ShopLayouts();
  //   }else{
  //     startWidget = ShopLoginScreen();
  //   }
  // }else{
  //   startWidget = OnBordingScreen();
  // }

  runApp(MyApp(/*startWidget*/));
}

class MyApp extends StatelessWidget {

  //final Widget startWidget;

  const MyApp(/*this.startWidget,*/ {super.key});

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
        /*BlocProvider(create: (context) => ShopCubit()
          ..getHomeData()
          ..getCategories()
          ..getFavouritesData()
          ..getProfileData(),
        ),*/
      ],
      child: BlocConsumer<MainCubit, MainStates>(
        listener: (context, state) {},
        builder: (context, state) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: lightTheme(),
          darkTheme: darkTheme(),
          themeMode:
              MainCubit.get(context).isLight ? ThemeMode.light : ThemeMode.dark,
          //hathy t3awen ki tabda te5dem 3ala barcha platforms t7ded breakpoints
          // mta3 el 3ordh kan fotou iraja3 screen o5ra hne itha 3ordh fat 950
          //iraja3 widget ali mawjouda fel desktop
          home: ScreenTypeLayout(
              breakpoints: ScreenBreakpoints(
                  tablet: 600,
                  desktop: 950,
                  watch: 300
              ),
              mobile: NativeCodeScreen(),
              desktop: Container(color: Colors.red),
          ),
        ),
      ),
    );
  }
}
