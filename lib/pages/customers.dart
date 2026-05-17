import 'package:flutter/material.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/header.dart';

class Customers extends StatefulWidget {
  const Customers({super.key});

  @override
  State<Customers> createState() => _CustomersState();
}

class _CustomersState extends State<Customers> {
  final ScrollController _myScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _myScrollController,
      child: SingleChildScrollView(
        controller: _myScrollController,
        child: Column(
          children: [
            const Header(),
            const SizedBox(height: 50),
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 10),
              child: const Text(
                'العملاء',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: titleColor),
              ),
            ),
            const SizedBox(height: 30),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 15,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: mainColor,
                        width: 1,
                      )
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.person_outline, color: mainColor,),
                          Text('اسم العميل', style: TextStyle(color: mainColor,),)
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.phone_outlined, color: mainColor,),
                          Text('هاتف العميل', style: TextStyle(color: mainColor,),)
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.pin_drop_outlined, color: mainColor,),
                          Text('موقع العميل', style: TextStyle(color: mainColor,),)
                        ],
                      ),
                    ],
                  )
                );
              },
            )

          ],
        ),
      ),
    );
  }
}


