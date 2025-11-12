// ignore_for_file: prefer_const_constructors, avoid_print, avoid_unnecessary_containers, prefer_const_literals_to_create_immutables, sized_box_for_whitespace

import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        leading: const Icon(
          Icons.menu,
        ),
        title: const Text(
          "First App",
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notification_add),
            onPressed: () {
              print("Notification");
            },
          ),
          IconButton(
              onPressed: () {
                print("Search");
              },
              icon: const Icon(Icons.search)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0)
              ),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Stack(
                alignment: AlignmentDirectional.bottomCenter,
                children: [
                  Image(
                    fit: BoxFit.cover,
                    height: 150,
                    width: 150,
                    image: NetworkImage("https://th.bing.com/th/id/OIP.cBJYN7goSfgl0cR7C4hMpwHaEK?rs=1&pid=ImgDetMain"),
                  ),
                  Container(
                    padding: EdgeInsetsDirectional.symmetric(
                      vertical: 5,
                    ),
                    color: Colors.black.withOpacity(.6),
                    width: double.infinity,
                    child: Text(
                      "GOAT",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
