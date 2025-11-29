import 'package:flutter/material.dart';
import 'dart:math';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double xOffSet = 0;
  double yOffSet = 0;
  bool isDrawerOpen = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      transform: Matrix4.translationValues(xOffSet, yOffSet, 0)
        ..scale(isDrawerOpen ? 0.85 : 1.00)
        ..rotateZ(isDrawerOpen ? 30 * pi / 300 : 0),
        duration: Duration(microseconds: 200),
       color: Colors.white,
       child:SingleChildScrollView(
         child: Column(
           children: [
             SizedBox(height: 50,),
             Container(
               margin: EdgeInsets.symmetric(horizontal: 20),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   isDrawerOpen ?
                   GestureDetector(
                     onTap:(){
                       setState(() {
                         xOffSet = 0;
                         yOffSet = 0;
                         isDrawerOpen = false;
                       });
                     },
                     child: Icon(Icons.arrow_back),
                   ) :
                   GestureDetector(
                     onTap:(){
                       setState(() {
                         xOffSet = 290;
                         yOffSet = 50;
                         isDrawerOpen = true;
                       });
                     },
                     child: Icon(Icons.menu),
                   ),
                   Text("Beautiful Drawer",
                     style: TextStyle(
                         fontSize: 20,
                         color: Colors.black,
                       decoration: TextDecoration.none
                     ),),
                   Container(

                   )
                 ],
               ),
             ),
             SizedBox(height: 40,),
             Column(
               children: [
                 NewPadding(image1: "assets/cock.png",text1: "Cock",image2: "assets/horse.png",text2: "Horse",),
                 SizedBox(height: 40,),
                 NewPadding(image1: "assets/lion.png",text1: "Lion",image2: "assets/zibra.png",text2: "Zibra",),
                 SizedBox(height: 40,),
                 NewPadding(image1: "assets/tiger.png",text1: "Tiger",image2: "assets/eagle.png",text2: "Eagle",),
                 SizedBox(height: 40,),
                 NewPadding(image1: "assets/tiger.png",text1: "Tiger",image2: "assets/eagle.png",text2: "Eagle",),
                 NewPadding(image1: "assets/cock.png",text1: "Cock",image2: "assets/horse.png",text2: "Horse",),
                 SizedBox(height: 40,),
               ],
             )
           ],
         ),
       ) ,
    );
  }
}

class NewPadding extends StatelessWidget {
  final String image1;
  final String text1;
  final String image2;
  final String text2;
  const NewPadding({
    super.key, required this.image1, required this.text1, required this.image2, required this.text2,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: 20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 150,
          height: 160,
         decoration: BoxDecoration(
           color: Colors.white,
           borderRadius: BorderRadius.circular(15),
           boxShadow: [
             BoxShadow(
               color: Colors.grey.withOpacity(0.1),
               spreadRadius: 2,
               blurRadius: 5,
               offset: Offset(0, 0)
             )
           ]
         ),
          child: Column(
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Image(image: AssetImage(image1),width: 120,),
              ),
              Text(text1,
              style: TextStyle(fontSize: 15),
              )
            ],
          ),
        ),
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 0)
                )
              ]
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Image(image: AssetImage(image2),width: 120,),
              ),
              Text(text2,
                style: TextStyle(fontSize: 15),
              )
            ],
          ),
        ),
      ],
    ),
    );
  }
}
