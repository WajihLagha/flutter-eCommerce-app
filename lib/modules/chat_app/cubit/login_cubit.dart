import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/models/shop_models/shop_login_model.dart';
import 'package:flutter_projects/shared/network/remote/dio_helper.dart';

import '../../../../shared/network/remote/end_points.dart';
import 'login_states.dart';

class ShopLoginCubit extends Cubit<ChatLoginStates>{
  ShopLoginCubit() : super(ChatLoginInitialState());

  static ShopLoginCubit get(context) => BlocProvider.of(context);
  late ShopLoginModel loginModel;

  var obsecur = true;

  void passwordShown(){
    obsecur = !obsecur;
    emit(ChatLoginPasswordShown());
  }


  void loginUser({
    required String email,
    required String password,
    }){
    emit(ChatLoginLoadingState());
    DioHealper.postData(
        url: login,
        data: {
          "email": email,
          "password": password,
        },
    ).then((value){
      loginModel = ShopLoginModel.fromJson(value.data);
      emit(ChatLoginSuccessState(/*loginModel*/));

    }).catchError((error){
      print(error.toString());

      emit(ChatLoginErrorState(/*error.toString()*/));
    });
  }

}