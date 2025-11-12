// ignore_for_file: prefer_const_constructors, avoid_print, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:flutter_projects/shared/components/components.dart';

class LoginScreen extends StatefulWidget
{
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  @override
  void initState() {
    super.initState();
  }

  var emailController = TextEditingController();

  var passwordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  var obsecur = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20,),
                  defaultInputField(
                      controler: emailController,
                      keybord: TextInputType.emailAddress,
                      prefix: Icons.email,
                      text: "Email",

                  ),
                  SizedBox(height: 12,),
                  defaultInputField(
                    controler: passwordController,
                    keybord: TextInputType.visiblePassword,
                    prefix: Icons.lock,
                    text: "Password",
                    obsecure: obsecur,
                    sufix: obsecur ? Icons.visibility : Icons.visibility_off ,
                    sufixFunction: (){
                      setState(() {
                        obsecur = !obsecur;
                      });
                    },
                  ),
                  SizedBox(height: 20,),
                  defaultButton(
                    onPress: (){
                        if (formKey.currentState!.validate()){
                          print(emailController.text);
                        }
                      },
                    text: "login",
                  ),
                  SizedBox(height: 8,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account!",
                        style: TextStyle(
                          fontSize: 15,
                        ),
                      ),
                      TextButton(onPressed: (){}, child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
