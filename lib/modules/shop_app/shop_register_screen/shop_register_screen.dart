import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/modules/shop_app/shop_register_screen/cubit/register_cubit.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/styles/color.dart';

import 'cubit/register_states.dart';

class ShopRegisterScreen extends StatelessWidget {
  var emailController = TextEditingController();
  var nameController = TextEditingController();
  var passwordController = TextEditingController();
  var phoneController = TextEditingController();

  var registerKey = GlobalKey<FormState>();

  ShopRegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ShopRegisterCubit(),
      child: BlocConsumer<ShopRegisterCubit, ShopRegisterStates>(
        listener: (context, state) {},
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsetsDirectional.all(30),
                child: Form(
                  key: registerKey,
                  child: Column(
                    children: [
                      Text(
                        "Register Now",
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        "If you want the best you are in the right place !!",
                        style: TextStyle(
                          fontSize: 12,
                          color: CupertinoColors.systemGrey,
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      defaultInputField(
                        controler: nameController,
                        keybord: TextInputType.name,
                        prefix: Icons.person_outlined,
                        text: "Name",
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      defaultInputField(
                        controler: emailController,
                        keybord: TextInputType.emailAddress,
                        prefix: Icons.email_outlined,
                        text: "Email",
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      defaultInputField(
                        controler: phoneController,
                        keybord: TextInputType.phone,
                        prefix: Icons.phone_android_outlined,
                        text: "phone",
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      defaultInputField(
                        controler: passwordController,
                        keybord: TextInputType.visiblePassword,
                        prefix: Icons.lock,
                        text: "Password",
                        sufixFunction: () {
                          ShopRegisterCubit.get(context).passwordShown();
                        },
                        sufix: ShopRegisterCubit.get(context).obsecur
                            ? Icons.visibility
                            : Icons.visibility_off,
                        obsecure: ShopRegisterCubit.get(context).obsecur,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      ConditionalBuilder(
                        condition: state is! ShopRegisterLoadingState,
                        fallback: (context) => CircularProgressIndicator(),
                        builder: (context) => defaultButton(
                          text: "REGISTER NOW",
                          reduis: 10,
                          color: defaultColors,
                          onPress: () {
                            if (registerKey.currentState!.validate()) {
                              ShopRegisterCubit.get(context).registerUser(
                                  email: emailController.text,
                                  password: passwordController.text,
                                  name: nameController.text,
                                  phone: phoneController.text);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
