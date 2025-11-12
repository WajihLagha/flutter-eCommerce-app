import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/cubit.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/states.dart';
import 'package:flutter_projects/models/shop_models/shop_categories_model.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    CategoriesDataModel model = ShopCubit.get(context).categoriesModel.data;
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {},
      builder: (context, state) => ListView.separated(
        physics: BouncingScrollPhysics(),
          itemBuilder: (context, index) => CategorieBuilder(context, model.data[index]),
          separatorBuilder: (context, index) => Padding(
                padding: const EdgeInsetsDirectional.only(start: 20),
                child: Container(
                  color: Colors.grey[300],
                  height: 1,
                  width: double.infinity,
                ),
              ),
          itemCount: model.data.length),
    );
  }

  Widget CategorieBuilder(context, DataModel model) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Stack(
          alignment: AlignmentDirectional.bottomStart,
          children: [
            Image(
              image: NetworkImage(
                  model.image),
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Container(
              color: Colors.black12,
              alignment: AlignmentDirectional.center,
              height: 100,
              child: Row(
                children: [
                  Text(
                    model.name,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
