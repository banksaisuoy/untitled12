import 'package:flutter/material.dart';
import 'package:untitled12/Profile.dart';
import 'package:untitled12/Wecome.dart';


class Loginscreen extends StatefulWidget {
  const Loginscreen({Key? key}) : super(key: key);

  @override
  State<Loginscreen> createState() => _Loginscreen();
}

class _Loginscreen extends State<Loginscreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  final formKey = GlobalKey<FormState>();
  Profile profile = Profile(email: '', password: ' ');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("สร้างบัญชีผู้ใช้"),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("email",style: TextStyle(fontSize: 20)),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(
                height: 15,
              ),
              Text("password",style: TextStyle(fontSize: 20)),
              TextFormField(
                onSaved: (email){
                  profile.email = email!;
                },
                obscureText: true,
              ),
              SizedBox(
                width:double.infinity ,
                child: ElevatedButton(
                  onPressed: (){
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context){
                  return WecomeScreen();
                  })
                  );
                  },
                  child: Text("ล็อกอิน",style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
