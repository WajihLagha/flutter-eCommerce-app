// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_projects/modules/shop_app/shop_login/shop_login_screen.dart';
import 'package:flutter_projects/shared/components/components.dart';
import 'package:flutter_projects/shared/network/local/cache_healper.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../shared/styles/color.dart';

class OnBordingModel {
  String title;
  String image;
  String description;
  OnBordingModel(
      {required this.title, required this.image, required this.description});
}

class OnBordingScreen extends StatefulWidget {

  const OnBordingScreen({super.key});

  @override
  State<OnBordingScreen> createState() => _OnBordingScreenState();
}

class _OnBordingScreenState extends State<OnBordingScreen> {

  PageController bordingController = PageController();
  bool isLast = false;

  List<OnBordingModel> onBordings = [
    OnBordingModel(
        title: "screen title 1",
        image: "assets/images/shop.jpg",
        description: "description 1"),
    OnBordingModel(
        title: "screen title 2",
        image: "assets/images/shop.jpg",
        description: "description 2"),
    OnBordingModel(
        title: "screen title 3",
        image: "assets/images/shop.jpg",
        description: "description 3"),
  ];

  void submit(){
    CacheHealper.putData(key: "onBording", data: true).then((value){
      navigateAndRemove(context, ShopLoginScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              submit();
              navigateAndRemove(context, ShopLoginScreen());
            },
            child: Text(
              "SKIP",
              style: TextStyle(
                fontSize: 15,
                color: defaultColors,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                itemBuilder: (context, index) => pageItem(onBordings[index]),
                controller: bordingController,
                physics: BouncingScrollPhysics(),
                onPageChanged: (index){
                  if (index == onBordings.length -1){
                    isLast = true;
                  }
                  else{
                    isLast = false;
                  }
                },
                itemCount: onBordings.length,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SmoothPageIndicator(
                  controller: bordingController,
                  count: onBordings.length,
                  effect: ExpandingDotsEffect(
                    dotColor: Colors.grey,
                    activeDotColor: defaultColors,
                    spacing: 5,
                    expansionFactor: 4,
                    dotHeight: 10,
                    dotWidth: 10,
                  ),
                ),
                Spacer(),
                FloatingActionButton(
                  onPressed: () {
                    if (isLast){
                      submit();
                    }else{
                      bordingController.nextPage(
                        duration: Duration(milliseconds: 750),
                        curve: Curves.linear,
                      );
                    }
                  },
                  backgroundColor: defaultColors,
                  child: Icon(Icons.arrow_forward_ios_outlined),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget pageItem(OnBordingModel model) => Container(
        padding: EdgeInsetsDirectional.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(
                model.image,
                fit: BoxFit.contain,
              ),
            ),
            Text(
              model.title,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Text(
              model.description,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 22,
            ),
          ],
        ),
      );
}
