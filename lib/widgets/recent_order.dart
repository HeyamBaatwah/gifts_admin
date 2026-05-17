// --- ويدجت جدول الطلبات الأخيرة ---

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/database_methods.dart';

class RecentOrdersTable extends StatefulWidget {
  const RecentOrdersTable({super.key});

  @override
  State<RecentOrdersTable> createState() => _RecentOrdersTableState();
}

class _RecentOrdersTableState extends State<RecentOrdersTable> {

  Stream? ordersStream;

  // جلب الطلبات
  getOrders() async {

    ordersStream = DatabaseMethods().getPendingOrders();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    getOrders();
  }

  @override
  Widget build(BuildContext context) {

    return StreamBuilder(
      stream: ordersStream,
      builder: (context, AsyncSnapshot snapshot) {

        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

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
            data: Theme.of(context).copyWith(
              dividerColor: const Color(0xFFF1F3F5),
            ),

            child: DataTable(

              columns: const [

                DataColumn(
                  label: Text(
                    'رقم الطلب',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                DataColumn(
                  label: Text(
                    'العميل',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                DataColumn(
                  label: Text(
                    'عدد المنتجات',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                DataColumn(
                  label: Text(
                    'تاريخ الطلب',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                DataColumn(
                  label: Text(
                    'الحالة',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],

              rows: snapshot.data.docs.map<DataRow>((doc) {

                Timestamp timestamp = doc["createdAt"];

                DateTime date = timestamp.toDate();

                return _buildDataRow(
                  doc.id,
                  doc["customerId"],
                  doc["items"].length.toString(),
                  "${date.day}-${date.month}-${date.year}",
                  doc["status"],
                  Colors.orange,
                );

              }).toList(),
            ),
          ),
        );
      },
    );
  }

  DataRow _buildDataRow(
      String id,
      String customer,
      String itemCount,
      String date,
      String status,
      Color statusColor,
      ) {

    return DataRow(
      cells: [

        DataCell(
          Text(
            id,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        DataCell(
          Text(customer),
        ),

        DataCell(
          Text(itemCount),
        ),

        DataCell(
          Text(
            date,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 13,
            ),
          ),
        ),

        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),

            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}