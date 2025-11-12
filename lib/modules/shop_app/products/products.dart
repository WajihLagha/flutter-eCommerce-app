import 'package:carousel_slider/carousel_slider.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/cubit.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/states.dart';
import 'package:flutter_projects/models/shop_models/shop_categories_model.dart';
import 'package:flutter_projects/models/shop_models/shop_home_model.dart';
import 'package:flutter_projects/shared/styles/color.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return ConditionalBuilder(
          condition: ShopCubit.get(context).modelCome &&
              ShopCubit.get(context).categoriesModel.data.data.isNotEmpty,
          builder: (context) =>
              homeBuilder(ShopCubit.get(context).model, context),
          fallback: (context) => Center(child: CircularProgressIndicator(
            color: defaultColors,
          )),
        );
      },
    );
  }

  Widget homeBuilder(HomeModel model, context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CarouselSlider(
            items: model.data.banners
                .map((e) => Image(
                      image: NetworkImage(e.image),
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ))
                .toList(),
            options: CarouselOptions(
              height: 220,
              initialPage: 0,
              viewportFraction: 1.0,
              reverse: false,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 5),
              autoPlayAnimationDuration: Duration(seconds: 3),
              autoPlayCurve: Curves.fastOutSlowIn,
              scrollDirection: Axis.horizontal,
              enableInfiniteScroll: true,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            "Categories",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => categoriesBuilder(context, ShopCubit.get(context).categoriesModel.data.data[index],),
                separatorBuilder: (context, index) => SizedBox(width: 8,),
                itemCount: ShopCubit.get(context).categoriesModel.data.data.length,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            "New Products",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Container(
            color: Colors.grey[200],
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              mainAxisSpacing: 3,
              crossAxisSpacing: 2,
              childAspectRatio: 1 / 1.72,
              children: List.generate(
                model.data.products.length,
                (index) => productsBuilder(model.data.products[index], context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget categoriesBuilder(context, DataModel model) => Stack(
        alignment: AlignmentDirectional.bottomStart,
        children: [
          Image(
            image: NetworkImage(model.image),
            height: 100,
            width: 100,
          ),
          Container(
            color: Colors.black.withValues(alpha: 0.7),
            alignment: Alignment.center,
            width: 100,
            height: 30,
            child: Text(
              model.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),
        ],
      );

  Widget productsBuilder(ProductModel model, context) {
    bool boolfav = ShopCubit.get(context).mapFavourites[model.id] ?? false;
    return Column(
      children: [
        Container(
          padding: EdgeInsetsDirectional.only(
            start: 1,
            top: 4,
            end: 1,
          ),
          color: Colors.white,
          child: Stack(
            alignment: AlignmentDirectional.bottomStart,
            children: [
              Image(
                image: NetworkImage(model.image),
                width: double.infinity,
                height: 200,
              ),
              if (model.discount > 0)
                Container(
                  color: Colors.red,
                  padding: EdgeInsets.symmetric(horizontal: 3),
                  child: Text(
                    'discount',
                    style: TextStyle(fontSize: 11, color: Colors.white),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            color: Colors.white,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                SizedBox(
                  height: 8,
                ),
                Text(
                  model.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.black87,
                      ),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text(
                      "${model.price.round()}",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: defaultColors,
                          ),
                    ),
                    Text("\$",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: defaultColors,
                      ),
                    ),
                    SizedBox(
                      width: 6,
                    ),
                    if (model.discount > 0)
                      Text(
                        "${model.oldprice.round()}",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 11,
                              color: Colors.black38,
                              decoration: TextDecoration.lineThrough,
                            ),
                      ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        ShopCubit.get(context).changeFavorites(model.id);
                      },
                      icon: Icon(
                        boolfav ? Icons.favorite : Icons.favorite_border_outlined,
                        color: Colors.red,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
