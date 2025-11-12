import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/shared/mainCubit/states.dart';
import 'package:flutter_projects/shared/network/local/cache_healper.dart';

class MainCubit extends Cubit<MainStates>{
  MainCubit() : super(MainInitaialState());

  static MainCubit get(context) => BlocProvider.of(context);

  bool isLight = true;

  void loudTheme() async{

    isLight = CacheHealper.getBool("theme") ?? true;
    emit(MainChangeThemeState());

  }

  void changeTheme() async{

    isLight = ! isLight;

    CacheHealper.putBool(
        key: "theme",
        data: isLight).then((value){
      emit(MainChangeThemeState());
    });

  }

}