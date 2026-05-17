// --- ويدجت جدول الطلبات الأخيرة ---
import 'package:flutter/material.dart';

class RecentOrdersTable extends StatelessWidget {
  const RecentOrdersTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: const Color(0xFFF1F3F5)),
        child: DataTable(
          columns: const [
            DataColumn(label: Text('رقم الطلب', style: TextStyle(fontWeight: FontWeight.bold))),
            DataColumn(label: Text('العميل', style: TextStyle(fontWeight: FontWeight.bold))),
            DataColumn(label: Text('عدد المنتجات', style: TextStyle(fontWeight: FontWeight.bold))),
            DataColumn(label: Text('تاريخ الطلب', style: TextStyle(fontWeight: FontWeight.bold))),
            DataColumn(label: Text('الحالة', style: TextStyle(fontWeight: FontWeight.bold))),
          ],
          rows: [
            _buildDataRow('#1024', 'أحمد عبدالله', '3', '1-5-2026', 'قيد التجهيز', Colors.orange),
            _buildDataRow('#1024', 'أحمد عبدالله', '3', '1-5-2026', 'قيد التجهيز', Colors.orange),
            _buildDataRow('#1024', 'أحمد عبدالله', '3', '1-5-2026', 'قيد التجهيز', Colors.orange),
          ],
        ),
      ),
    );
  }

  DataRow _buildDataRow(String id, String customer, String item, String wrapType, String status, Color statusColor) {
    return DataRow(cells: [
      DataCell(Text(id, style: const TextStyle(fontWeight: FontWeight.bold))),
      DataCell(Text(customer)),
      DataCell(Text(item)),
      DataCell(Text(wrapType, style: TextStyle(color: Colors.grey[700], fontSize: 13))),
      DataCell(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ]);
  }
}