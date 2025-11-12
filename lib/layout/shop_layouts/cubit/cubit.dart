import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/states.dart';
import 'package:flutter_projects/models/shop_models/shop_categories_model.dart';
import 'package:flutter_projects/models/shop_models/shop_change_favorites_model.dart';
import 'package:flutter_projects/models/shop_models/shop_favourites_model.dart';
import 'package:flutter_projects/models/shop_models/shop_home_model.dart';
import 'package:flutter_projects/models/shop_models/shop_login_model.dart';
import 'package:flutter_projects/modules/shop_app/categories/categories.dart';
import 'package:flutter_projects/modules/shop_app/favorites/favorites.dart';
import 'package:flutter_projects/modules/shop_app/settings/settings.dart';
import 'package:flutter_projects/shared/network/remote/dio_helper.dart';
import 'package:flutter_projects/shared/network/remote/end_points.dart';
import '../../../modules/shop_app/products/products.dart';
import '../../../shared/components/constants.dart';

class ShopCubit extends Cubit<ShopStates> {
  ShopCubit() : super(ShopInitialState());

  static ShopCubit get(context) => BlocProvider.of(context);

  int curentIndex = 0;

  List<Widget> bottomScreens = [
    Products(),
    Categories(),
    Favorites(),
    Settings(),
  ];

  void changeShopNavBar(index) {
    curentIndex = index;
    emit(ShopChangeButtomNavState());
  }

  late HomeModel model;
  bool modelCome = false;
  Map<int, bool> mapFavourites = {};

  void getHomeData() {
    emit(ShopLoadingHomeDataState());
    print(token);
    DioHealper.getData(
      url: home,
      token: token,
    ).then((value) {
      model = HomeModel.fromJson(value.data);
      modelCome = true;

      for (var e in model.data.products) {
        mapFavourites.addAll({e.id: e.inFavourite});
      }

      emit(ShopSuccessHomeDataState());
    }).catchError((error) {
      print(error.toString());
      emit(ShopErrorHomeDataState());
    });
  }

  late CategoriesModel categoriesModel;

  void getCategories() {
    emit(ShopLoadingHomeDataState());
    DioHealper.getData(
      url: categorie,
    ).then((value) {
      categoriesModel = CategoriesModel.fromJson(value.data);

      emit(ShopSuccessCategoriesState());
    }).catchError((error) {
      print(error.toString());
      emit(ShopErrorCategoriesState());
    });
  }

  late ChangeFavouritesModel changeFavouritesModel;

  void changeFavorites(int idProduct) {
    mapFavourites[idProduct] = !mapFavourites[idProduct]!;
    emit(ShopChangeFavouritesState());

    DioHealper.postData(
      url: favorites,
      data: {"product_id": idProduct},
      token: token,
    ).then((value) {
      changeFavouritesModel = ChangeFavouritesModel.fromJson(value.data);
      if (!changeFavouritesModel.status) {
        mapFavourites[idProduct] = !mapFavourites[idProduct]!;
      } else {
        getFavouritesData();
      }
      print("change favourite");
      emit(ShopSuccessChangeFavouritesState());
    }).catchError((error) {
      print(error.toString());
      emit(ShopErrorChangeFavouritesState());
    });
  }

  late FavouriteModel favouriteModel;

  void getFavouritesData() {
    emit(ShopLoadingFavouritesState());

    DioHealper.getData(
      url: favorites,
      token: token,
    ).then((value) {
      favouriteModel = FavouriteModel.fromJson(value.data);
      print("getFavourite");

      emit(ShopSuccessFavouritesState());
    }).catchError((error) {
      print(error.toString());
      emit(ShopErrorFavouritesState());
    });
  }

  late ShopLoginModel loginModel;

  void getProfileData() {
    emit(ShopLoadingProfileState());

    DioHealper.getData(
      url: profile,
      token: token,
    ).then((value) {
      loginModel = ShopLoginModel.fromJson(value.data);

      emit(ShopSuccessProfileState());
    }).catchError((error) {
      print(error.toString());
      emit(ShopErrorProfileState());
    });
  }

  void updateProfileData({
    required String name,
    required String email,
    required String phone,
  }) {
    emit(ShopLoadingUpdateProfileState());

    DioHealper.putData(url: profile, token: token, data: {
      "name": name,
      "phone": phone,
      "email": email,
    }).then((value) {
      loginModel = ShopLoginModel.fromJson(value.data);

      emit(ShopSuccessUpdateProfileState());
    }).catchError((error) {
      print(error.toString());
      emit(ShopErrorUpdateProfileState());
    });
  }
}
