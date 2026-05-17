import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gift_admin/models/database_methods.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/header.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {

  final ScrollController _myScrollController =
  ScrollController();

  Stream? ordersStream;

  // جلب الطلبات
  getOrders() async {

    ordersStream =
        DatabaseMethods().getOrders();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    getOrders();
  }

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

                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
            ),

            const SizedBox(height: 30),

            StreamBuilder(
              stream: ordersStream,

              builder: (context, AsyncSnapshot snapshot) {

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return ListView.builder(

                  shrinkWrap: true,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount:
                  snapshot.data.docs.length,

                  itemBuilder: (context, index) {

                    DocumentSnapshot ds =
                    snapshot.data.docs[index];

                    Timestamp timestamp =
                    ds["createdAt"];

                    DateTime date =
                    timestamp.toDate();

                    bool isConfirmed =
                        ds["status"] == "confirmed";

                    bool isCompleted =
                        ds["status"] == "completed";

                    return Container(

                      margin: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),

                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(20),

                        border: Border.all(
                          color: mainColor,
                          width: 1,
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.end,

                        children: [

                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                            children: [

                              // الأزرار
                              Row(
                                children: [

                                  ElevatedButton(

                                    style:
                                    ElevatedButton.styleFrom(
                                      backgroundColor:
                                      mainColor,

                                      padding:
                                      const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 6,
                                      ),
                                    ),

                                    onPressed:
                                    isConfirmed ||
                                        isCompleted
                                        ? null
                                        : () async {

                                      Map<String, dynamic>
                                      updateInfo = {

                                        "status":
                                        "confirmed",
                                      };

                                      await DatabaseMethods()
                                          .updateOrder(
                                        ds.id,
                                        updateInfo,
                                      );
                                    },

                                    child: const Text(
                                      'تأكيد الطلب',

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  ElevatedButton(

                                    style:
                                    ElevatedButton.styleFrom(
                                      backgroundColor:
                                      mainColor,

                                      padding:
                                      const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 6,
                                      ),
                                    ),

                                    onPressed:
                                    isCompleted
                                        ? null
                                        : () async {

                                      Map<String, dynamic>
                                      updateInfo = {

                                        "status":
                                        "completed",
                                      };

                                      await DatabaseMethods()
                                          .updateOrder(
                                        ds.id,
                                        updateInfo,
                                      );
                                    },

                                    child: const Text(
                                      'اتمام الطلب',

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // بيانات الطلب
                              Expanded(
                                child: Wrap(

                                  alignment:
                                  WrapAlignment.end,

                                  spacing: 20,
                                  runSpacing: 10,

                                  children: [

                                    _buildOrderHeaderItem(
                                      Icons.numbers_outlined,
                                      ds.id,
                                    ),

                                    _buildOrderHeaderItem(
                                      Icons.date_range_outlined,
                                      "${date.day}-${date.month}-${date.year}",
                                    ),

                                    _buildOrderHeaderItem(
                                      Icons.person_outline,
                                      ds["customerId"],
                                    ),

                                    _buildOrderHeaderItem(
                                      Icons.payments_outlined,
                                      "${ds["totalAmount"]} ر.س",
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          const Divider(
                            color: mainGrey,
                            thickness: 0.5,
                          ),

                          const SizedBox(height: 15),

                          // المنتجات
                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              const Text(
                                'المنتجات المطلوبة: ',

                                style: TextStyle(
                                  color: mainGrey,
                                  fontSize: 16,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Column(

                                  crossAxisAlignment:
                                  CrossAxisAlignment.end,

                                  children:
                                  List.generate(

                                    ds["items"].length,

                                        (prodIndex) {

                                      var item =
                                      ds["items"][prodIndex];

                                      return Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                          vertical: 4.0,
                                        ),

                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.end,

                                          children: [

                                            Text(
                                              '(الكمية: ${item["quantity"]})',

                                              style: TextStyle(
                                                color:
                                                mainGrey.withOpacity(
                                                  0.8,
                                                ),

                                                fontSize: 14,
                                              ),
                                            ),

                                            const SizedBox(width: 10),

                                            Text(
                                              item["name"],

                                              style:
                                              const TextStyle(
                                                color:
                                                mainColor,
                                                fontWeight:
                                                FontWeight
                                                    .w500,
                                                fontSize: 15,
                                              ),
                                            ),

                                            const SizedBox(width: 8),

                                            const Icon(
                                              Icons.circle,
                                              size: 8,
                                              color: mainColor,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    );
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }

  // عنصر بيانات الطلب
  Widget _buildOrderHeaderItem(
      IconData icon,
      String label,
      ) {

    return Row(
      mainAxisSize: MainAxisSize.min,

      children: [

        Text(
          label,

          style: const TextStyle(
            color: mainGrey,
            fontSize: 15,
          ),
        ),

        const SizedBox(width: 8),

        Icon(
          icon,
          color: mainColor,
          size: 20,
        ),
      ],
    );
  }
}