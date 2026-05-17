import 'package:flutter/material.dart';
import 'package:gift_admin/widgets/colors.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageColor,
      body: Center(
        child: Container(
          height: 400,
          width: 500,
          padding: EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(50)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('تسجيل الدخول', style: TextStyle(color: mainColor, fontSize: 25, fontWeight: FontWeight.bold),),
              SizedBox(height: 40,),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "البريد الالكتروني",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(50)),
                    borderSide: BorderSide(width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(50)),
                    borderSide: BorderSide(color: mainColor, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "الرقم السري",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(50)),
                    borderSide: BorderSide(width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(50)),
                    borderSide: BorderSide(color: mainColor, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    padding: EdgeInsets.symmetric(horizontal: 160, vertical: 20)
                ),
                onPressed: () {
                  // تسجيل الدخول
                  // اذا تم التأكد انه الادمن يفتح له صفحة index
                },
                child: Text('تسجيل الدخول', style: TextStyle(color: Colors.white,fontSize: 16),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
