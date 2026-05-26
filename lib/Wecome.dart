import 'package:flutter/material.dart';
import 'package:untitled12/FoodMeun.dart';

class WecomeScreen extends StatelessWidget {
  List<FoodMeun> meun=[
    FoodMeun(name: "แมว1", price: "50", img: "asstes/images/picture1.jpg"),
    FoodMeun(name: "แมว1", price: "50", img: "asstes/images/picture2.jpg"),
    FoodMeun(name: "แมว1", price: "50", img: "asstes/images/picture3.jpg"),
    FoodMeun(name: "แมว1", price: "50", img: "asstes/images/picture4.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("เลือกเมนูอาหาร"),
      ),
      body: ListView.builder(
          itemCount: meun.length,
          itemBuilder: (BuildContext context, int index) {
          FoodMeun food=meun[index];
          return ListTile(
            leading: Image.asset(food.name),
            title: Text(food.name,style: TextStyle(fontSize: 35)),
            subtitle: Text("ราคา"+food.price+"บาท"),
            onTap: (){
            print("เลือกเมนู= "+food.name);
            },
          );
          }
      ),
    );
  }
}
