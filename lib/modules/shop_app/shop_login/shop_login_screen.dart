import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/layout/shop_layouts/shop_layouts.dart';
import 'package:flutter_projects/modules/shop_app/shop_login/cubit/login_cubit.dart';
import 'package:flutter_projects/modules/shop_app/shop_login/cubit/login_states.dart';
import 'package:flutter_projects/modules/shop_app/shop_register_screen/shop_register_screen.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/network/local/cache_healper.dart';
import 'package:flutter_projects/shared/styles/color.dart';

import '../../../shared/components/constants.dart';

class ShopLoginScreen extends StatelessWidget {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  var loginKey = GlobalKey<FormState>();

  ShopLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ShopLoginCubit(),
      child: BlocConsumer<ShopLoginCubit, ShopLoginStates>(
        listener: (context, state) {
          if (state is ShopLoginSuccessState) {
            if (state.loginModel.status) {
              token = state.loginModel.data?.token;

              if (token != null) {
                CacheHealper.putData(key: "token", data: token).then((value) {
                  navigateAndRemove(context, ShopLayouts());
                });
              } else {
                showToest(
                  msg: "Login successful but token is missing.",
                  state: ToastStates.error,
                );
              }
            } else {
              showToest(msg: state.loginModel.message ?? "Message NULL",
                  state: ToastStates.error,
              );
            }
          }
        },
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsetsDirectional.all(30),
                child: Form(
                  key: loginKey,
                  child: Column(
                    children: [
                      Text(
                        "LOGIN",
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
                        controler: emailController,
                        keybord: TextInputType.emailAddress,
                        prefix: Icons.email_outlined,
                        text: "Email",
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
                          ShopLoginCubit.get(context).passwordShown();
                        },
                        sufix: ShopLoginCubit.get(context).obsecur
                            ? Icons.visibility
                            : Icons.visibility_off,
                        obsecure: ShopLoginCubit.get(context).obsecur,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      ConditionalBuilder(
                        condition: state is! ShopLoginLoadingState,
                        fallback: (context) => CircularProgressIndicator(),
                        builder: (context) => defaultButton(
                          text: "LOGIN",
                          reduis: 10,
                          color: defaultColors,
                          onPress: () {
                            if (loginKey.currentState!.validate()) {
                              ShopLoginCubit.get(context).loginUser(
                                email: emailController.text,
                                password: passwordController.text,
                              );
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "If you don't have an account !",
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            ),
                            TextButton(
                                onPressed: () {
                                  navigateTo(context, ShopRegisterScreen());
                                },
                                child: Text(
                                  "REGISTER",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ))
                          ])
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
