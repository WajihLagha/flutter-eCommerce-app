import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/models/shop_models/shop_login_model.dart';
import 'package:flutter_projects/shared/network/remote/dio_helper.dart';

import '../../../../shared/network/remote/end_points.dart';
import 'register_states.dart';

class ShopRegisterCubit extends Cubit<ShopRegisterStates>{
  ShopRegisterCubit() : super(ShopRegisterInitialState());

  static ShopRegisterCubit get(context) => BlocProvider.of(context);
  late ShopLoginModel loginModel;

  var obsecur = true;

  void passwordShown(){
    obsecur = !obsecur;
    emit(ShopRegisterPasswordShown());
  }


  void registerUser({
    required String email,
    required String password,
    required String name,
    required String phone,
    }){
    emit(ShopRegisterLoadingState());

    DioHealper.postData(
        url: "register",
        data: {
          "email": email,
          "password": password,
          "phone": phone,
          "name": name,
        },
    ).then((value){
      loginModel = ShopLoginModel.fromJson(value.data);

      emit(ShopRegisterSuccessState(loginModel));
    }).catchError((error){
      print(error.toString());

      emit(ShopRegisterErrorState(error.toString()));
    });
  }

}