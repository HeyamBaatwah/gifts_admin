import 'package:flutter/material.dart';
import 'package:gift_admin/pages/customers.dart';
import 'package:gift_admin/pages/dashboard.dart';
import 'package:gift_admin/pages/orders.dart';
import 'package:gift_admin/pages/products.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/navigation_sidebar.dart';

class Index extends StatefulWidget {
  const Index({super.key});

  @override
  State<Index> createState() => _IndexState();
}

class _IndexState extends State<Index> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    const Dashboard(),
    const Products(),
    const Orders(),
    const Customers(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageColor,
      body: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          NavigationSidebar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: IndexedStack(
                index: _selectedIndex, // يعرض الصفحة بناءً على الرقم المحدد
                children: _screens,
              )
            ),
          )
        ],
      ),
    );
  }
}
