import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:gift_admin/models/database_methods.dart';
import 'package:gift_admin/services/excel_service.dart';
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

  Stream? productStream;

  TextEditingController nameController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  getProducts() async {
    productStream = DatabaseMethods().getProducts();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getProducts();
  }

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
            const SizedBox(height: 50),

            Container(
              alignment: Alignment.centerRight,
              child: Text(
                'المنتجات',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                // ➕ إضافة منتج يدوي
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                  ),
                  onPressed: () {
                    _showAddProductDialog(context);
                  },
                  child: const Text(
                    'اضافة منتج',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),

                const SizedBox(width: 20),

                // 📁 رفع ملف Excel (WEB FIXED)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                  ),
                  onPressed: () async {
                    FilePickerResult? result =
                    await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: ['xlsx'],
                      withData: true, // مهم جدًا للويب
                    );

                    if (result != null) {
                      Uint8List? bytes = result.files.first.bytes;

                      if (bytes == null) return;

                      await ExcelService()
                          .importProductsFromExcelBytes(bytes);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("تم رفع المنتجات بنجاح"),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'رفع ملف',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            StreamBuilder(
              stream: productStream,
              builder: (context, AsyncSnapshot snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: snapshot.data.docs.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    DocumentSnapshot ds = snapshot.data.docs[index];

                    return ProductCard(
                      id: ds.id,
                      name: ds["name"],
                      category: ds["category"],
                      price: ds["price"].toString(),
                      image: ds["image"],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ➕ إضافة منتج يدوي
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
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'اسم المنتج',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(
                    labelText: 'الصنف',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(
                    labelText: 'السعر',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: imageController,
                  decoration: const InputDecoration(
                    labelText: 'الصوره',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء',
                  style: TextStyle(color: mainGrey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: mainColor,
              ),
              onPressed: () async {
                Map<String, dynamic> productInfo = {
                  "name": nameController.text,
                  "category": categoryController.text,
                  "price": priceController.text,
                  "image": imageController.text,
                };

                await DatabaseMethods().addProduct(productInfo);

                Navigator.pop(context);

                nameController.clear();
                categoryController.clear();
                priceController.clear();
                imageController.clear();
              },
              child: const Text(
                'حفظ المنتج',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}