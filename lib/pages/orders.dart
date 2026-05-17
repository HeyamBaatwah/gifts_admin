import 'package:flutter/material.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/header.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  final ScrollController _myScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _myScrollController,
      thumbVisibility: true,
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
                'الطلبات',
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
                    crossAxisAlignment: CrossAxisAlignment.start, // جعل المحاذاة تبدأ من اليمين بشكل صحيح
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Wrap(
                            spacing: 20,
                            runSpacing: 10,
                            children: [
                              _buildOrderHeaderItem(Icons.numbers_outlined, 'رقم الطلب'),
                              _buildOrderHeaderItem(Icons.date_range_outlined, 'تاريخ الطلب'),
                              _buildOrderHeaderItem(Icons.person_outline, 'رقم العميل'),
                              _buildOrderHeaderItem(Icons.payments_outlined, 'المجموع'),
                            ],
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: mainColor,
                                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6)
                            ),
                            onPressed: () {
                              // يحول الحالة حق الطلب الى completed ويحذف الزر ذا
                            },
                            child: Text('انهاء الطلب', style: TextStyle(color: Colors.white,fontSize: 12),),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                      const Divider(color: mainGrey, thickness: 0.5), // خط فاصل ناعم لتنظيم شكل الكرت
                      const SizedBox(height: 15),

                      // الصف الثاني: المنتجات المطلوبة (هنا كان الخطأ وتم إصلاحه)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'المنتجات المطلوبة: ',
                            style: TextStyle(color: mainGrey, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 15),

                          // حل المشكلة: إحاطة الـ Column بـ Expanded لمنع تمدد العرض لانهائياً
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(2, (prodIndex) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.circle, size: 8, color: mainColor), // نقطة صغيرة كـ Bullet point
                                      const SizedBox(width: 8),
                                      const Text(
                                        'اسم المنتج',
                                        style: TextStyle(color: mainColor, fontWeight: FontWeight.w500, fontSize: 15),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        '(الكمية: 2)',
                                        style: TextStyle(color: mainGrey.withOpacity(0.8), fontSize: 14),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }

  // دالة مساعدة لتوليد الحقول العلوية للكرت بشكل نظيف ومختصر
  Widget _buildOrderHeaderItem(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: mainColor, size: 20),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: mainGrey, fontSize: 15)),
      ],
    );
  }
}