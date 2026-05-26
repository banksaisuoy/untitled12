import 'package:flutter/material.dart';
import 'package:untitled12/Login.dart';
import 'package:untitled12/Register.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("GradsFood"),
      ),
      body: Padding(
          padding: EdgeInsets.all(10.0),
        child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          Image.asset("assets/images/123.jpg"),
            SizedBox(
              width: double.infinity,
              child:
              ElevatedButton.icon(
                onPressed:(){
                  Navigator.push(context,
                      MaterialPageRoute(
                          builder: (context){
                    return RegisterScreen();
                  })
                  );
                },
            icon: Icon(Icons.add),
            label:Text("สร้างบัญชีผู้ใช้งาน",style: TextStyle(fontSize: 20)),
            ),
            ),
            SizedBox(
              width: double.infinity,
              child:
              ElevatedButton.icon(
                onPressed:(){
                  Navigator.push(context,
                      MaterialPageRoute(
                          builder: (context){
                            return Loginscreen();
                          })
                  );
                },
                icon: Icon(Icons.login),
                label:Text("เข้าสู่ระบบ",style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}
