import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gift_admin/models/database_methods.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/dashboard_header.dart';
import 'package:gift_admin/widgets/header.dart';
import 'package:gift_admin/widgets/kpi_card.dart';
import 'package:gift_admin/widgets/recent_order.dart';

class Dashboard extends StatefulWidget {
const Dashboard({super.key});

@override
State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

Map<String, dynamic> stat = {};

// دالة الإحصائيات
getStatistics() async {

// =========================
// الطلبات
// =========================

QuerySnapshot ordersSnapshot =
await FirebaseFirestore.instance
    .collection("Orders")
    .get();

int ordersCount = ordersSnapshot.docs.length;

double totalSales = 0;

for (var doc in ordersSnapshot.docs) {

totalSales +=
double.parse(doc["totalAmount"].toString());
}

// =========================
// المستخدمين
// =========================

QuerySnapshot usersSnapshot =
await FirebaseFirestore.instance
    .collection("Users")
    .get();

int usersCount = usersSnapshot.docs.length;

// =========================
// المنتجات
// =========================

QuerySnapshot productsSnapshot =
await FirebaseFirestore.instance
    .collection("Products")
    .get();

int productsCount = productsSnapshot.docs.length;

// =========================
// تخزين الإحصائيات
// =========================

stat = {
"totalSales": totalSales,
"ordersCount": ordersCount,
"usersCount": usersCount,
"productsCount": productsCount,
};

setState(() {});
}

@override
void initState() {
super.initState();

getStatistics();
}

@override
Widget build(BuildContext context) {

return Column(
crossAxisAlignment: CrossAxisAlignment.end,

children: [

Header(),

const DashboardHeader(),

const SizedBox(height: 30),

// كروت الإحصائيات
Wrap(
spacing: 20,
runSpacing: 20,

children: [

KpiCard(
title: 'إجمالي المبيعات',
value: '${stat["totalSales"] ?? 0} ريال',
icon: Icons.monetization_on_outlined,
),

KpiCard(
title: 'الطلبات الجديدة',
value: '${stat["ordersCount"] ?? 0} طلب',
icon: Icons.shopping_bag_outlined,
),

KpiCard(
title: 'عدد العملاء',
value: '${stat["usersCount"] ?? 0} عميل',
icon: Icons.people_outline,
),

KpiCard(
title: 'المنتجات النشطة',
value: '${stat["productsCount"] ?? 0} منتج',
icon: Icons.grid_view_outlined,
),
],
),

const SizedBox(height: 80),

// عنوان الطلبات الأخيرة
Container(
alignment: Alignment.centerRight,

child: Text(
'آخر طلبات الهدايا',

style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.bold,
color: titleColor,
),
),
),

const SizedBox(height: 15),

const RecentOrdersTable(),
],
);
}
}

