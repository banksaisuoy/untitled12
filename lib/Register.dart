import 'package:flutter/material.dart';
import 'package:untitled12/Profile.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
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
                {
                  print(
                    "email = ${profile.email}  password = ${profile.password}");

                }
              },
                child: Text("ลงทะเบียน",style: TextStyle(fontSize: 20)),
            ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}
