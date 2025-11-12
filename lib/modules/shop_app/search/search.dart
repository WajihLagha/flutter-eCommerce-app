import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/cubit.dart';
import 'package:flutter_projects/models/shop_models/shop_favourites_model.dart';
import 'package:flutter_projects/modules/shop_app/search/cubit/search_cubit.dart';
import 'package:flutter_projects/shared/components/components.dart';

import 'cubit/search_states.dart';

class Search extends StatelessWidget {
  Search({super.key});

  var formkey = GlobalKey<FormState>();
  var searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(),
      child: BlocConsumer<SearchCubit, SearchStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(),
            body: Form(
              key: formkey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    defaultInputField(
                      controler: searchController,
                      keybord: TextInputType.text,
                      prefix: Icons.search_outlined,
                      text: "Search",
                      onSubmit: (value) {
                        SearchCubit.get(context)
                            .searchProduct(text: searchController.text);
                      },
                    ),
                    SizedBox(height: 10),
                    if (state is SearchLoadingState) LinearProgressIndicator(),
                    SizedBox(height: 10),
                    if (state is SearchSuccessState)
                      Expanded(
                        child: ListView.separated(
                            physics: BouncingScrollPhysics(),
                            itemBuilder: (context, index) =>
                                listeSearchProductBuilder(
                                    context,
                                    SearchCubit.get(context)
                                        .model
                                        .data
                                        .products[index]),
                            separatorBuilder: (context, index) => Padding(
                                  padding: const EdgeInsetsDirectional.all(10),
                                  child: Container(
                                    color: Colors.grey[300],
                                    height: 1,
                                    width: double.infinity,
                                  ),
                                ),
                            itemCount: SearchCubit.get(context)
                                .model
                                .data
                                .products
                                .length),
                      )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
