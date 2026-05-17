import 'package:flutter/material.dart';
import 'package:gift_admin/widgets/colors.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50,),
              Text(
                'أهلاً بك في لوحة التحكم',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: titleColor),
              ),
              SizedBox(height: 4),
              Text(
                'تابع مبيعات متجرك وحالة تجهيز الهدايا اليوم.',
                style: TextStyle(fontSize: 14, color: mainGrey),
              ),
            ],
          ),
        ],
    );
  }
}