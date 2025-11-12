// ignore_for_file: prefer_const_constructors

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/models/shop_models/shop_search_model.dart';
import 'package:flutter_projects/shared/cupid/cupid.dart';
import 'package:flutter_projects/shared/cupit_note/cupit_note.dart';
import 'package:flutter_projects/shared/cupit_note/states_note.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../layout/shop_layouts/cubit/cubit.dart';
import '../../models/shop_models/shop_favourites_model.dart';
import '../../modules/news_app/web_view/web_screen.dart';
import '../styles/color.dart';
// import 'package:flutter_projects/shared/components/constants.dart';

Widget defaultButton({
  Color color = Colors.orangeAccent,
  double width = double.infinity,
  bool isUpper = true,
  required String text,
  required Null Function() onPress,
  double reduis = 00,
}) =>
    Container(
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(reduis),
        color: defaultColors,
      ),
      width: double.infinity,
      child: MaterialButton(
        onPressed: onPress,
        child: Text(
          isUpper ? text.toString() : text,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
    );

Widget defaultInputField({
  required TextEditingController controler,
  required TextInputType keybord,
  bool obsecure = false,
  required IconData prefix,
  Color prefixColor = Colors.orangeAccent,
  IconData? sufix,
  Null Function()? sufixFunction,
  Null Function()? onTap,
  Null Function(String)? onChange,
  Null Function(String)? onSubmit,
  required String text,
  bool enable = true,
  int? maxLine = 1,
}) =>
    TextFormField(
      controller: controler,
      keyboardType: keybord,
      obscureText: obsecure,
      validator: (value) {
        if (value!.isEmpty) {
          return "Required field";
        }
        return null;
      },
      decoration: InputDecoration(
        prefixIcon: Icon(
          prefix,
        ),
        prefixIconColor: defaultColors,
        suffixIcon: IconButton(
          icon: Icon(
            sufix,
          ),
          onPressed: sufixFunction,
        ),
        labelText: text,
        border: OutlineInputBorder(),
      ),
      onTap: onTap,
      enabled: enable,
      maxLines: maxLine,
      onChanged: onChange,
      onFieldSubmitted: onSubmit,
    );

Widget buildTaskItem(Map model, context) => Dismissible(
      key: Key(model['id'].toString()),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.tealAccent,
              radius: 40,
              child: Text(
                "${model['time']}",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              width: 20,
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${model['title']}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${model['date']}",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 20,
            ),
            IconButton(
              onPressed: () {
                AppCubid.get(context)
                    .updateDatabase(status: "Done", id: model['id']);
              },
              icon: Icon(
                Icons.check_box,
                color: Colors.green,
              ),
            ),
            IconButton(
              onPressed: () {
                AppCubid.get(context)
                    .updateDatabase(status: "Archive", id: model['id']);
              },
              icon: Icon(
                Icons.archive_sharp,
                color: Colors.black38,
              ),
            ),
          ],
        ),
      ),
      onDismissed: (direction) {
        AppCubid.get(context).deleteDatabase(id: model['id']);
      },
    );

Widget buildNoteItem(Map model, context) {
  return BlocConsumer<CubitNote, NoteStates>(
    listener: (context, state) {},
    builder: (context, state) => Dismissible(
      key: Key(model['id'].toString()),
      onDismissed: (direction) {
        CubitNote.get(context).deleteNoteDatabase(id: model['id']);
      },
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.black12,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: IntrinsicHeight(
              // Ensures that children have the same height
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.brown[200],
                    radius: 30,
                    child: Text(
                      "${model['id']}",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${model["title"]}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${model["body"]}",
                          style: TextStyle(
                            fontSize: 16,
                          ),
                          maxLines: CubitNote.get(context).maxline,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text(
                          "13 April 2024",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.black38,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          CubitNote.get(context).updateNoteDatabase(
                              status: "archive", id: model["id"]);
                        },
                        icon: Icon(
                          Icons.archive_outlined,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Widget buildNewsItem(article, context) {
  String networkImage = article['urlToImage'] ??
      "https://th.bing.com/th/id/R.f5eda951ad23b74c1f63016f68a8804e?rik=9NtVz5q9frQPbg&pid=ImgRaw&r=0";
  return InkWell(
    onTap: () {
      navigateTo(context, WebScreen(url: article['url']));
    },
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(networkImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(
            width: 20,
          ),
          Expanded(
            child: SizedBox(
              height: 120,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      "${article['title']}",
                      style: Theme.of(context).textTheme.bodyLarge,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    "${article['publishedAt']}",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget buildNewsCnditional(list, context, {isSearch = false}) =>
    ConditionalBuilder(
      condition: list.isNotEmpty,
      builder: (context) => ListView.separated(
        itemBuilder: (context, index) => buildNewsItem(list[index], context),
        separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(
            left: 20,
          ),
          child: Container(
            height: 1,
            color: Colors.black26,
          ),
        ),
        itemCount: list.length,
        physics: BouncingScrollPhysics(),
      ),
      fallback: (context) => isSearch
          ? Center(
              child: Container(
                child: Icon(
                  Icons.manage_search_outlined,
                  size: 200,
                  color: Colors.grey[100],
                ),
              ),
            )
          : Center(
              child: CircularProgressIndicator(
              color: Colors.teal,
            )),
    );

void navigateTo(context, widget) =>
    Navigator.push(context, MaterialPageRoute(builder: (context) => widget));
void navigateAndRemove(context, widget)=>
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => widget,), (Route<dynamic> route) => false);

void showToest({
  required String msg,
  required ToastStates state,})
{
  Fluttertoast
      .showToast(
        msg: msg,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
        backgroundColor: chooseToastColor(state),
        textColor: Colors.white,
        fontSize: 16.0
      );

}

enum ToastStates {succsess, warning, error}

Color chooseToastColor(ToastStates state){
  Color color;
  switch(state){
    case ToastStates.succsess :
      color = Colors.green;
      break;
    case ToastStates.warning :
      color = Colors.amber;
      break;
    case ToastStates.error :
      color = Colors.red;
      break;
}
  return color;

}

Widget listeProductBuilder(context, Product model) {
  bool boolfav = ShopCubit.get(context).mapFavourites[model.id] ?? false;
  return Container(
    height: 150,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          alignment: AlignmentDirectional.bottomStart,
          children: [
            Image(
              image: NetworkImage(
                  model.image),
              width: 150,
              height: 150,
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
                Spacer(),
                Row(
                  children: [
                    Text(
                      "${model.price.round()}" ,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: defaultColors,
                      ),
                    ),
                    Text(
                      "\$",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: defaultColors,
                      ),
                    ),
                    SizedBox(
                      width: 6,
                    ),
                    if (model.discount > 0)
                      Text(
                        "${model.oldPrice.round()} ",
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
                        boolfav = ! boolfav;
                      },
                      icon: Icon(
                        boolfav? Icons.favorite : Icons.favorite_border_outlined,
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
    ),
  );
}

Widget listeSearchProductBuilder(context, ProductSearch model ) {
  bool boolfav = model.inFavorites;
  return Container(
    height: 150,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          alignment: AlignmentDirectional.bottomStart,
          children: [
            Image(
              image: NetworkImage(
                  model.image),
              width: 150,
              height: 150,
            ),
            // if (/*model.discount*/1 > 0)
            //   Container(
            //     color: Colors.red,
            //     padding: EdgeInsets.symmetric(horizontal: 3),
            //     child: Text(
            //       'discount',
            //       style: TextStyle(fontSize: 11, color: Colors.white),
            //     ),
            //   ),
          ],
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
                Spacer(),
                Row(
                  children: [
                    Text(
                      "${model.price.round()}" ,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: defaultColors,
                      ),
                    ),
                    Text(
                      "\$",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: defaultColors,
                      ),
                    ),
                    SizedBox(
                      width: 6,
                    ),
                    // if (model.discount > 0)
                    //   Text(
                    //     "${model.oldPrice.round()} ",
                    //     style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    //       fontSize: 11,
                    //       color: Colors.black38,
                    //       decoration: TextDecoration.lineThrough,
                    //     ),
                    //   ),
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
    ),
  );
}

