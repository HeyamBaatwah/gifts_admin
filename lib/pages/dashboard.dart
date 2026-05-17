import 'package:flutter/material.dart';
import 'package:gift_admin/pages/orders.dart';
import 'package:gift_admin/pages/products.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/header.dart';
import 'package:gift_admin/widgets/navigation_sidebar.dart';
import 'package:gift_admin/widgets/dashboard_header.dart';
import 'package:gift_admin/widgets/recent_order.dart';

import '../widgets/kpi_card.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Header(),
        const DashboardHeader(),
        const SizedBox(height: 30),

        // صف كروت الإحصائيات (KPIs)
        const Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            KpiCard(
              title: 'إجمالي المبيعات',
              value: '4,500 ريال',
              icon: Icons.monetization_on_outlined,
            ),
            KpiCard(
              title: 'الطلبات الجديدة',
              value: '24 طلب',
              icon: Icons.shopping_bag_outlined,
            ),
            KpiCard(
              title: 'عدد العملاء',
              value: '50 عميل',
              icon: Icons.people_outline,
            ),
            KpiCard(
              title: 'المنتجات النشطة',
              value: '312 منتج',
              icon: Icons.grid_view_outlined,
            ),

          ],
        ),
        SizedBox(height: 80),

        // جدول آخر الطلبات الواردة
        Container(
          alignment: Alignment.centerRight,
          child: Text(
            'آخر طلبات الهدايا',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: titleColor),
          ),
        ),
        const SizedBox(height: 15),
        const RecentOrdersTable(),
      ],
    );
  }
}

