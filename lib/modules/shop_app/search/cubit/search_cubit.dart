import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/models/shop_models/shop_search_model.dart';
import 'package:flutter_projects/modules/shop_app/search/cubit/search_states.dart';
import 'package:flutter_projects/shared/network/remote/dio_helper.dart';

import '../../../../shared/components/constants.dart';
import '../../../../shared/network/remote/end_points.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit () : super(SearchInitialState());

  static SearchCubit get(context) => BlocProvider.of(context);

  late SearchModel model;

  void searchProduct({
    String text = "",
  }){
    emit(SearchLoadingState());

    DioHealper.postData(
        url: search,
        token: token,
        data: {
          "text" : text,
        }
    ).then((value) {
      model = SearchModel.fromJson(value.data);

      emit(SearchSuccessState());
    }).catchError((error) {
      print(error.toString());

      emit(SearchErrorState(error));
    });
  }

}