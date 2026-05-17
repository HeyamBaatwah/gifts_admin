import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gift_admin/pages/login.dart';
import 'package:gift_admin/widgets/colors.dart';

class Header extends StatelessWidget {
const Header({super.key});

@override
Widget build(BuildContext context) {

return Row(
mainAxisAlignment: MainAxisAlignment.end,

children: [

const CircleAvatar(
backgroundColor: mainColor,

child: Text(
'A',

style: TextStyle(
color: Colors.white,
fontWeight: FontWeight.bold,
),
),
),

IconButton(

icon: const Icon(
Icons.logout_outlined,
color: Colors.grey,
),

onPressed: () async {

// تسجيل الخروج
await FirebaseAuth.instance.signOut();

// الانتقال لصفحة تسجيل الدخول
Navigator.pushReplacement(
context,

MaterialPageRoute(
builder: (context) => const Login(),
),
);
},
),
],
);
}
}