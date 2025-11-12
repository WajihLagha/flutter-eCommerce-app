import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/cubit.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/states.dart';
import 'package:flutter_projects/modules/shop_app/search/search.dart';
import 'package:flutter_projects/shared/components/components.dart';


class ShopLayouts extends StatelessWidget {
  const ShopLayouts({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = ShopCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text("GoatStore"),
              actions: [
                IconButton(
                  onPressed: () {
                    navigateTo(context, Search());
                  },
                  icon: Icon(
                    Icons.search_outlined,
                    semanticLabel: "search",
                  ),
                ),
                IconButton(
                    onPressed: (){},
                    icon: Icon(Icons.shopping_cart_sharp),
                ),
              ],
            ),
            body: cubit.bottomScreens[cubit.curentIndex],
            bottomNavigationBar: BottomNavigationBar(
              items: [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined),
                  label: "Home"
                ),
                BottomNavigationBarItem(
                    icon: Icon(Icons.category_outlined),
                  label: "Categories"
                ),
                BottomNavigationBarItem(
                    icon: Icon(Icons.favorite_border_outlined),
                  label: "Favorites"
                ),
                BottomNavigationBarItem(
                    icon: Icon(Icons.settings),
                  label: "Settings"
                ),
              ],
              onTap: (index) {
                cubit.changeShopNavBar(index);
              },
              currentIndex: cubit.curentIndex,
            ),
          );
        });
  }
}
