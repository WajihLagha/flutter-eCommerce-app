import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/cubit.dart';
import 'package:flutter_projects/layout/shop_layouts/cubit/states.dart';
import 'package:flutter_projects/models/shop_models/shop_login_model.dart';
import 'package:flutter_projects/modules/shop_app/shop_login/shop_login_screen.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/network/local/cache_healper.dart';

class Settings extends StatelessWidget {

  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var formkey = GlobalKey<FormState>();

  Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
        listener: (context, state) {},
        builder: (context, state) {
          ShopLoginModel model = ShopCubit.get(context).loginModel;
          if (nameController.text.isEmpty) {
            nameController.text = model.data.name;
            emailController.text = model.data.email;
            phoneController.text = model.data.phone;
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: formkey,
              child: Column(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.red,
                    ),
                    child: Image(
                      image: NetworkImage(model.data.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  defaultInputField(
                    controler: nameController,
                    keybord: TextInputType.text,
                    prefix: Icons.person,
                    text: "name",
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  defaultInputField(
                      controler: emailController,
                      keybord: TextInputType.emailAddress,
                      prefix: Icons.email,
                      text: "email"),
                  SizedBox(
                    height: 20,
                  ),
                  defaultInputField(
                      controler: phoneController,
                      keybord: TextInputType.phone,
                      prefix: Icons.phone,
                      text: "phone"),
                  SizedBox(
                    height: 25,
                  ),
                  defaultButton(
                    text: "Update",
                    onPress: () {
                      ShopCubit.get(context).updateProfileData(
                        name: nameController.text,
                        email: emailController.text,
                        phone:  phoneController.text,
                      );
                    },
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  defaultButton(
                    text: "Logout",
                    onPress: () {
                      CacheHealper.removeData(key: "token");
                      navigateAndRemove(context, ShopLoginScreen());
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }
}
