// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/models/shop_models/shop_favourites_model.dart';

import '../../../layout/shop_layouts/cubit/cubit.dart';
import '../../../layout/shop_layouts/cubit/states.dart';
import '../../../shared/components/components.dart';
import '../../../shared/styles/color.dart';

class Favorites extends StatelessWidget {
  const Favorites({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {},
      builder: (context, state) => ListView.separated(
          physics: BouncingScrollPhysics(),
          itemBuilder: (context, index) => listeProductBuilder(context, ShopCubit.get(context).favouriteModel.data.data[index].product),
          separatorBuilder: (context, index) => Padding(
            padding: const EdgeInsetsDirectional.all(10),
            child: Container(
              color: Colors.grey[300],
              height: 1,
              width: double.infinity,
            ),
          ),
          itemCount: ShopCubit.get(context).favouriteModel.data.data.length),
    );
  }

}
