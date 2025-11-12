class HomeModel {
  late bool status;
  late HomeDataModel data;

  HomeModel.fromJson(Map<String, dynamic> json){
    status = json["status"];
    data = HomeDataModel.fromJson(json["data"]);
  }

}

class HomeDataModel {
  List<BannersModel> banners = [];
  List<ProductModel> products = [];

  HomeDataModel.fromJson(Map<String, dynamic> json){
    json["banners"].forEach((e) {
      banners.add(BannersModel.fromJson(e));
    });

    json["products"].forEach((e) {
      products.add(ProductModel.fromJson(e));
    });
  }


}

class BannersModel {
  late int id;
  late String image;

  BannersModel.fromJson(Map<String, dynamic> json){
    id = json["id"];
    image = json["image"];
  }
}

class ProductModel {
  late int id;
  late String name;
  late dynamic price;
  late dynamic oldprice;
  late dynamic discount;
  late String image;
  late bool inFavourite;
  late bool inCart;

  ProductModel.fromJson(Map<String, dynamic> json){
    id = json["id"];
    name  = json["name"];
    price = json["price"];
    oldprice = json["old_price"];
    discount = json["discount"];
    image = json["image"];
    inFavourite = json["in_favorites"];
    inCart = json["in_cart"];
  }
}