// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace, avoid_unnecessary_containers

import 'package:flutter/material.dart';

class MessengerScreen extends StatelessWidget {
  const MessengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        titleSpacing: 16,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 23,
              backgroundImage: NetworkImage("https://media.licdn.com/dms/image/D4E03AQGJLdqicNnWiA/profile-displayphoto-shrink_200_200/0/1668372521826?e=2147483647&v=beta&t=GxAwC55s5XWddMFGMf9ZPZ8D2ONxP3nTLkcYSDsQHXs"),
            ),
            SizedBox(width: 15,),
            Text(
              "Chats",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions:
        [
          IconButton(
              onPressed: (){},
              icon: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.blue,
                  child: Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                    size: 17,
                  ),
              ),
            color: Colors.white,
            iconSize: 13,
          ),
          SizedBox(width: 2,),
          IconButton(
            onPressed: (){},
            icon: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.blue,
              child: Icon(
                Icons.edit,
                color: Colors.white,
                size: 17,
              ),
            ),
            color: Colors.white,
            iconSize: 13,
          ),
        ],

      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:
            [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.grey[200],
                ),
                padding: EdgeInsets.all(6.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      size: 25,
                    ),
                    SizedBox(width: 15,),
                    Text(
                      "Search",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Container(
                height: 110,
                child: ListView.separated(
                    itemBuilder: (context, index) => buildStoryItem(),
                    separatorBuilder: (context, index) => SizedBox(width: 20.0,),
                    itemCount: 10,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              SizedBox(height: 20.0,),
              Container(
                width: double.infinity,
                // height: 100,
                child: ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => buildChatItem(),
                    separatorBuilder: (context, index) => SizedBox(height: 10.0,),
                    itemCount: 20),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStoryItem() => Container(
    width: 60,
    child: Column(
      children:
      [
        Stack(
          alignment: AlignmentDirectional.bottomEnd,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage("https://media.licdn.com/dms/image/D4E03AQGJLdqicNnWiA/profile-displayphoto-shrink_200_200/0/1668372521826?e=2147483647&v=beta&t=GxAwC55s5XWddMFGMf9ZPZ8D2ONxP3nTLkcYSDsQHXs"),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(
                  bottom: 3,
                  end: 3
              ),
              child: CircleAvatar(
                radius: 6,
                backgroundColor: Colors.white,
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(
                  bottom: 4,
                  end: 4
              ),
              child: CircleAvatar(
                radius: 5,
                backgroundColor: Colors.green,
              ),
            ),
          ],
        ),
        SizedBox(height: 5,),
        Text(
          "Wajih Lagha ",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
  Widget buildChatItem() => Row(
    children:
    [
      Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage("https://media.licdn.com/dms/image/D4E03AQGJLdqicNnWiA/profile-displayphoto-shrink_200_200/0/1668372521826?e=2147483647&v=beta&t=GxAwC55s5XWddMFGMf9ZPZ8D2ONxP3nTLkcYSDsQHXs"),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(
                bottom: 3,
                end: 3
            ),
            child: CircleAvatar(
              radius: 6,
              backgroundColor: Colors.white,
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(
                bottom: 4,
                end: 4
            ),
            child: CircleAvatar(
              radius: 5,
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
      SizedBox(width: 20,),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Wajih Lagha",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 3,),
            Row(
              children: [
                Expanded(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    'Hy! What are you do for living ?',
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 7),
                  child: CircleAvatar(
                    radius: 3,
                    backgroundColor: Colors.blue,
                  ),
                ),
                Text(
                  "02:47",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}
