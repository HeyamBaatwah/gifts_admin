
import 'package:flutter/material.dart';
import 'package:gift_admin/models/database_methods.dart';
import 'package:gift_admin/widgets/colors.dart';

class ProductCard extends StatefulWidget {

  final String id;
  final String name;
  final String category;
  final String price;
  final String image;

  const ProductCard({
    super.key,
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
  });

  @override
  State<ProductCard> createState() => ProductCardState();
}

class ProductCardState extends State<ProductCard> {

  TextEditingController nameController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Container(

      height: 200,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(15),

        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(-4, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [

          Container(
            padding: const EdgeInsets.all(20),

            alignment: Alignment.bottomCenter,

            height: 200,

            child: Image.network(
              widget.image,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(
              bottom: 10,
              left: 10,
              right: 10,
            ),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              crossAxisAlignment:
              CrossAxisAlignment.end,

              children: [

                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.end,

                  children: [

                    Text(
                      widget.name,

                      style: const TextStyle(
                        color: mainGrey,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),

                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                    ),

                    Text(
                      '${widget.price} ر.س',

                      style: const TextStyle(
                        color: titleColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),

                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),

                Row(
                  children: [

                    InkWell(
                      onTap: () {
                        _showAddProductDialog(context);
                      },

                      child: Container(
                        height: 35,
                        width: 35,

                        decoration: BoxDecoration(
                          color: mainColor,
                          borderRadius:
                          BorderRadius.circular(10),
                        ),

                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    InkWell(
                      onTap: () async {

                        await DatabaseMethods()
                            .deleteProduct(widget.id);
                      },

                      child: Container(
                        height: 35,
                        width: 35,

                        decoration: BoxDecoration(
                          color: mainColor,
                          borderRadius:
                          BorderRadius.circular(10),
                        ),

                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // تعديل المنتج
  void _showAddProductDialog(BuildContext context) {

    nameController.text = widget.name;
    categoryController.text = widget.category;
    priceController.text = widget.price;
    imageController.text = widget.image;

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

              Icon(
                Icons.add_shopping_cart,
                color: mainColor,
              ),

              SizedBox(width: 10),

              Text(
                'تعديل المنتج',

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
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
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                'إلغاء',
                style: TextStyle(color: mainGrey),
              ),
            ),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: mainColor,
              ),

              onPressed: () async {

                Map<String, dynamic> updateInfo = {

                  "name": nameController.text,
                  "category": categoryController.text,
                  "price": priceController.text,
                  "image": imageController.text,
                };

                await DatabaseMethods()
                    .updateProduct(
                  widget.id,
                  updateInfo,
                );

                Navigator.pop(context);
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