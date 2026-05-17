import 'package:flutter/material.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/header.dart';
import 'package:gift_admin/widgets/product_card.dart';


class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  final ScrollController _myScrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _myScrollController,
      child: SingleChildScrollView(
          controller: _myScrollController,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Header(),
            SizedBox(height: 50,),
            Container(
              alignment: Alignment.centerRight,
              child: Text(
                'المنتجات',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: titleColor,),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15)
                  ),
                  onPressed: () {
                    _showAddProductDialog(context);
                  },
                  child: Text('اضافة منتج', style: TextStyle(color: Colors.white,fontSize: 18),)
                ),
                SizedBox(width: 20,),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: mainColor,
                        padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15)
                    ),
                    onPressed: () {

                    },
                    child: Text('رفع ملف', style: TextStyle(color: Colors.white,fontSize: 18),)
                ),
              ],
            ),
            SizedBox(height: 30,),
            GridView.builder(
              shrinkWrap: true, // يمنع تمدد الجريد بشكل لانهائي داخل السكرول
              physics: const NeverScrollableScrollPhysics(), // يجعل التمرير يسند للأب المتواجد في الداشبورد
              itemCount: 40,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                return const ProductCard();
              },
            )
          ],
        ),
      ),
    );
  }

  void _showAddProductDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Row(
            children: [
              Icon(Icons.add_shopping_cart, color: mainColor),
              SizedBox(width: 10),
              Text(
                'إضافة منتج جديد',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
          content: const SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(
                    labelText: 'اسم المنتج',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'الصنف',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 15),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'السعر',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 15),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'الصوره',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('إلغاء', style: TextStyle(color: mainGrey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: mainColor),
              onPressed: () {
                // هنا تضع منطق حفظ البيانات لاحقاً
                Navigator.pop(context); // إغلاق الديالوج بعد الحفظ
              },
              child: const Text('حفظ المنتج', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}
